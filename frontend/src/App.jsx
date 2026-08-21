import { useEffect, useState } from 'react'
import './App.css'

function App() {
  const [health, setHealth] = useState(null)
  const [rows, setRows] = useState([])
  const [error, setError] = useState('')

  useEffect(() => {
    async function load() {
      try {
        const [healthRes, sampleRes] = await Promise.all([
          fetch('/api/health/'),
          fetch('/api/sample/'),
        ])
        if (!healthRes.ok || !sampleRes.ok) {
          throw new Error('Django API is not reachable. Start the backend on port 8000.')
        }
        const healthData = await healthRes.json()
        const sampleData = await sampleRes.json()
        setHealth(healthData)
        setRows(sampleData.rows || [])
        setError('')
      } catch (err) {
        setError(err.message)
      }
    }
    load()
  }, [])

  return (
    <main className="page">
      <p className="eyebrow">TE</p>
      <h1>Django + React</h1>
      <p className="lede">
        React on port 5173 talks to the Django API on port 8000.
      </p>

      {error ? <p className="error">{error}</p> : null}

      <section className="card">
        <h2>API health</h2>
        <pre>{health ? JSON.stringify(health, null, 2) : 'Loading…'}</pre>
      </section>

      <section className="card">
        <h2>Sample data</h2>
        <ul>
          {rows.map((row) => (
            <li key={row.stack}>
              {row.name} — {row.stack}
            </li>
          ))}
        </ul>
      </section>
    </main>
  )
}

export default App
