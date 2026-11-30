// Supabase connection for the Centriole Lab antibody database (see README.md).
// The anon key is meant to be public: security comes from the row-level policies in setup.sql.
window.CFG = {
  url: 'https://jfclgxxrfsciqqryenun.supabase.co',
  anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImpmY2xneHhyZnNjaXFxcnllbnVuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTYwNjU5NTMsImV4cCI6MjExMTY0MTk1M30.P0eAG0KKU2AEId9If4Mo54MNRH798oLPzr-RqS49gR4',
  labEmail: 'centriole-lab-editor@example.com',   // the shared editor account in Supabase > Authentication > Users
  bucket: 'stains'
};
