# Installation

1. **Prerequisites**  
   - Ruby ~> 3.3 (`ruby --version` should show 3.3.x)  
   - Bundler (install with `gem install bundler`)  
   - Git  
   - SQLite3 (development/test) or PostgreSQL (production)  

2. **Clone the repository**  
   ```
   git clone <repository-url>
   cd nook
   ```

3. **Install dependencies**  
   ```
   bundle install
   ```

4. **Configure environment**  
   - Optionally set the `PORT` variable to run the server on a different port (default 3000).  
   - For production, set `DATABASE_URL` to a PostgreSQL connection string.  
   - Development uses SQLite3 out of the box; no extra configuration is needed.

5. **Set up the database**  
   Run the migrations:  
   ```
   ruby bin/rails db:migrate
   ```  
   (Optional) Seed demo data:  
   ```
   ruby bin/rails db:seed
   ```

6. **Start the development server**  
   ```
   bin/rails server
   ```  
   Access the application at `http://localhost:3000` (or the port you specified).

7. **Run tests**  
   ```
   bin/rails test
   ```

8. **Build for production**  
   ```
   bin/rails assets:precompile
   ```

9. **Troubleshooting**  
   - *Missing gems*: Ensure you ran `bundle install` without errors.  
   - *Database connection*: Check `config/database.yml`; the default SQLite3 files are in `db/storage/`.  
   - *Port already in use*: Use a different `PORT` or stop the running process.  
   - *Migrations pending*: Run `ruby bin/rails db:migrate` to apply pending schema changes.