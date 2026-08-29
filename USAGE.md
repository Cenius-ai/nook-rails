# Usage

After starting the server, open your browser to `http://localhost:3000`. You will be greeted by the Devise login/registration page. If you ran `ruby bin/rails db:seed`, you can use the demo account credentials provided in the seed data (check `db/seeds.rb`) to log in. Otherwise, sign up for a new account.

**Main pages**
- **Dashboard** (`dashboard#index`) — Home page showing an overview of invoices and payment statuses.
- **Clients** — View, add, edit, and delete your freelance clients. Each client has a name, email, and other details.
- **Invoices** — Create invoices linked to a client, add multiple line items, and set the invoice status (draft, sent, paid, etc.). Track payment status directly from the invoice list or detail view.
- **Profile** — Update your account settings, change password, and manage email preferences.

**UI Features**
- **Navigation**: The top navbar provides quick links to all sections and a dark‑mode toggle.
- **Dark mode**: Click the toggle in the navbar to switch between light and dark themes; all pages adapt.

**Navigation**  
From the dashboard, click **Clients** to manage your client list. Click **Invoices** to see existing invoices or create new ones. Use the **Profile** link to adjust your user settings.

**Seeded demo data**  
After running `ruby bin/rails db:seed`, the application will contain sample clients, invoices, and line items for demonstration purposes.