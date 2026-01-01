import axios from 'axios'

const TOKEN_KEY = 'sheconnect_token'

export function saveToken(token){
  localStorage.setItem(TOKEN_KEY, token)
  axios.defaults.headers.common['Authorization'] = `Bearer ${token}`
}

export function getToken(){
  return localStorage.getItem(TOKEN_KEY)
}

export function removeToken(){
  localStorage.removeItem(TOKEN_KEY)
  delete axios.defaults.headers.common['Authorization']
}

export function setupAxios(){
  const t = getToken()
  if(t) axios.defaults.headers.common['Authorization'] = `Bearer ${t}`
}
