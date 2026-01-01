import React, {useEffect, useState} from 'react'
import axios from 'axios'

export default function Home(){
  const [services, setServices] = useState([])

  useEffect(()=>{
    const API = process.env.REACT_APP_API_URL || 'http://localhost:8000'
    axios.get(`${API}/users/services`)
      .then(r=>setServices(r.data))
      .catch(()=>setServices([]))
  },[])

  const handleBook = async (svc) => {
    const token = localStorage.getItem('sheconnect_token')
    if(!token){
      window.location.href = '/login'
      return
    }
    try{
      const payload = { expert_id: svc.expert_id || 1, service_id: svc.id, start_time: '2030-01-01T10:00:00' }
      const API = process.env.REACT_APP_API_URL || 'http://localhost:8000'
      const res = await axios.post(`${API}/sessions/`, payload)
      alert('Booked session: ' + JSON.stringify(res.data))
    }catch(err){
      alert('Booking failed')
    }
  }

  return (
    <div className="container">
      <h1>Services</h1>
      <div className="grid">
        {services.map(s=> (
          <div className="card" key={s.id}>
            <h3>{s.title}</h3>
            <p>{s.description}</p>
            <small>{s.duration_minutes} minutes</small>
            <div style={{marginTop:8}}>
              <button onClick={()=>handleBook(s)}>Book</button>
            </div>
          </div>
        ))}
      </div>
    </div>
  )
}
