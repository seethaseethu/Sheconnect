import React, {useEffect} from 'react'
import { Routes, Route, Link } from 'react-router-dom'
import Login from './pages/Login'
import Home from './pages/Home'
import { setupAxios, removeToken } from './lib/auth'

export default function App(){
  useEffect(()=>{
    setupAxios()
  },[])

  return (
    <div className="app-root">
      <header className="topbar">
        <Link to="/">SheConnect</Link>
        <div style={{marginLeft: 'auto'}}>
          {localStorage.getItem('sheconnect_token') ? (
            <button onClick={()=>{ removeToken(); window.location.reload(); }}>Logout</button>
          ) : (
            <Link to="/login">Login</Link>
          )}
        </div>
      </header>
      <main>
        <Routes>
          <Route path="/" element={<Home/>} />
          <Route path="/login" element={<Login/>} />
        </Routes>
      </main>
    </div>
  )
}
