# Centriole Lab antibody database

A searchable, shared inventory of the lab's ~1,200 antibodies: the Lab boxes (4 °C, −20 °C, secondaries, dyes, aliquots), Centriole Atlas, CiliAtlas and Immune Synapse. Each record shows where the tube is stored, dilutions and results (IF / ExM / WB), supplier and catalogue number, staining images, and links to expansion microscopy papers.

- **Browsing needs no account.** Anyone with the link can search and read.
- **Editing uses one shared lab password.** Edits include changing a record, adding an antibody, attaching an image or reference, and archiving a tube. Each person types their name once, and it is recorded on their edits.

The page is a static site, served by GitHub Pages. Edits and images are stored in a free Supabase project.

## One-time setup (about 10 minutes)

### 1. Supabase
1. In your Supabase account, create a new project (free tier is enough).
2. Go to **SQL Editor → New query**, paste the content of `setup.sql`, and click **Run**.
3. Go to **Authentication → Users → Add user → Create new user**. Enter:
   - an email address for the shared editor account (it doesn't need to receive mail, e.g. `centriole-lab-editor@example.org`);
   - the **lab password**;
   - tick **Auto confirm user**.
4. Go to **Authentication → Sign In / Providers** and turn **off** *Allow new users to sign up*. That way nobody can create another editor account.
5. Go to **Project Settings → API** and copy the **Project URL** and the **anon public** key.

### 2. Configure the page
Edit `config.js` and fill in the following:
- `url`: the Project URL;
- `anonKey`: the anon public key. It is meant to be public; the security comes from the policies in `setup.sql`;
- `labEmail`: the editor account email from step 1.3.

### 3. GitHub Pages
1. Push these files to the repository.
2. Go to **Settings → Pages → Build and deployment**. Choose **Deploy from a branch**, branch `main`, folder `/ (root)`.
3. The site appears at `https://<your-user>.github.io/<repo>/` after a minute.

## Day-to-day
- **Edit:** click **Sign in to edit**, enter your name and the lab password. You stay signed in on that browser.
- **Change the password:** go to Supabase → Authentication → Users → the editor account → reset the password. Everyone then uses the new one.
- **Export:** **Export (.xlsx)** downloads the whole database with all edits, one sheet per collection.
- **Backup:** the edits live in the `overrides` table. You can download it as CSV from Supabase → Table Editor.

## Files
| File | What it is |
|---|---|
| `index.html` | The app |
| `antibodies.json` | Base inventory, cleaned from the original Excel files, plus ExM literature links |
| `atlas/` | Centriole Atlas U-ExM images (one per antibody) |
| `paper/` | Panels from Laporte et al., *Cell* 2024 (doi:10.1016/j.cell.2024.03.025) |
| `config.js` | Your Supabase connection settings |
| `setup.sql` | One-time database setup |

## Privacy note
On a free GitHub account, Pages sites are public. Anyone who finds the URL can read the inventory, but cannot edit it without the lab password. If the inventory must stay private, use a private repository with GitHub Pro/Team, or keep the site on an internal server.
