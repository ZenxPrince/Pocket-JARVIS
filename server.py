import sqlite3, json, os, time
from pathlib import Path
from typing import Any
import requests
from fastapi import FastAPI
from pydantic import BaseModel
ROOT=Path.home()/ "Pocket-JARVIS"
DB=ROOT/"memory"/"pocket.db"
DB.parent.mkdir(parents=True,exist_ok=True)
app=FastAPI(title="Pocket-JARVIS Bridge",version="0.3.0")
def db():
 c=sqlite3.connect(DB); c.execute("CREATE TABLE IF NOT EXISTS memories(id INTEGER PRIMARY KEY, text TEXT, created REAL)"); c.execute("CREATE VIRTUAL TABLE IF NOT EXISTS memory_search USING fts5(text, content='')"); c.execute("CREATE TABLE IF NOT EXISTS chats(id INTEGER PRIMARY KEY, role TEXT, text TEXT, created REAL)"); return c
class Memory(BaseModel): text:str
class Chat(BaseModel): message:str
@app.get("/health")
def health(): return {"status":"ok","system":"Pocket-JARVIS","model_api":"http://127.0.0.1:8765/v1"}
@app.post("/memory")
def add_memory(m:Memory):
 c=db(); c.execute("INSERT INTO memories(text,created) VALUES (?,?)",(m.text,time.time())); c.execute("INSERT INTO memory_search(text) VALUES (?)",(m.text,)); c.commit(); c.close(); return {"saved":True}
@app.get("/memory/search")
def search(q:str):
 c=db(); rows=c.execute("SELECT text FROM memory_search WHERE memory_search MATCH ? LIMIT 10",(q,)).fetchall(); c.close(); return {"results":[r[0] for r in rows]}
@app.get("/memory")
def list_memory():
 c=db(); rows=c.execute("SELECT id,text,created FROM memories ORDER BY id DESC LIMIT 100").fetchall(); c.close(); return {"memories":[{"id":r[0],"text":r[1],"created":r[2]} for r in rows]}
@app.post("/chat")
def chat(m:Chat):
 payload={"model":"local","messages":[{"role":"user","content":m.message}],"stream":False}
 try:
  r=requests.post("http://127.0.0.1:8765/v1/chat/completions",json=payload,timeout=180); r.raise_for_status(); data=r.json()
  answer=data.get("choices",[{}])[0].get("message",{}).get("content","")
  c=db(); c.execute("INSERT INTO chats(role,text,created) VALUES(?,?,?)",("user",m.message,time.time())); c.execute("INSERT INTO chats(role,text,created) VALUES(?,?,?)",("assistant",answer,time.time())); c.commit(); c.close()
  return {"answer":answer}
 except Exception as e: return {"error":str(e),"model_endpoint":"http://127.0.0.1:8765"}
@app.get("/archive")
def archive():
 c=db(); rows=c.execute("SELECT role,text,created FROM chats ORDER BY id DESC LIMIT 200").fetchall(); c.close(); return {"messages":[{"role":r[0],"text":r[1],"created":r[2]} for r in rows]}