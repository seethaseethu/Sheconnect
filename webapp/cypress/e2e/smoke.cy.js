describe('SheConnect smoke tests', () => {
  const API = Cypress.env('API_URL') || 'http://127.0.0.1:8000'
  const APP = Cypress.env('APP_URL') || 'http://localhost:3000'

  it('loads home and lists services', () => {
    cy.visit(APP)
    cy.contains('Services')
    // call API directly to ensure services exist
    cy.request(`${API}/users/services`).its('status').should('eq', 200)
  })

  it('registers, logs in, and books a session', () => {
    const email = `cypress+${Date.now()}@example.com`
    // register via API (faster & less flakey)
    cy.request('POST', `${API}/auth/register`, { email, password: 'secret123', full_name: 'Cypress Test' }).then((reg) => {
      expect(reg.status).to.be.oneOf([200,201])
      // get token
      cy.request('POST', `${API}/auth/token`, { username: email, password: 'secret123' }).then(tok => {
        expect(tok.status).to.eq(200)
        const token = tok.body.access_token
        // create booking
        cy.request({
          method: 'POST',
          url: `${API}/sessions/`,
          headers: { Authorization: `Bearer ${token}` },
          body: { expert_id: 1, service_id: 1, start_time: '2030-01-01T10:00:00' }
        }).then(book => {
          expect(book.status).to.eq(200)
          expect(book.body).to.have.property('id')
        })
      })
    })
  })
})