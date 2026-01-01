import React, {useState} from 'react'
import axios from 'axios'
import { useNavigate } from 'react-router-dom'
import { saveToken } from '../lib/auth'

export default function Login(){
  const [email,setEmail] = useState('')
  const [password,setPassword] = useState('')
  const navigate = useNavigate()

  const API = process.env.REACT_APP_API_URL || 'http://localhost:8000'

  async function submit(e){
    e.preventDefault()
    try{
      const res = await axios.post(`${API}/auth/token`, new URLSearchParams({username: email, password}))
      const token = res.data.access_token
      saveToken(token)
      navigate('/')
    }catch(err){
      alert('Login failed')
    }
  }

  return (
    <div className="card">
      <h2>Login</h2>
      <form onSubmit={submit}>
        <input placeholder="Email" value={email} onChange={e=>setEmail(e.target.value)} />
        <input placeholder="Password" type="password" value={password} onChange={e=>setPassword(e.target.value)} />
        <button type="submit">Login</button>
      </form>
    </div>
  )
}
