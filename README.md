# Student Management

Keep student records, enter marks and attendance, and see GPAs update at once.

![Preview](preview.webp)

## Features

- Add, edit, remove, search and sort students
- Marks for four courses, with GPA and a grade chart
- Weekly attendance, with a count of students below 70%

## Run it

You need [Node.js](https://nodejs.org) 22.13 or newer. There are no packages to install.

```
git clone https://github.com/atikurNSU/student-management.git
cd student-management
npm start
```

Then open http://localhost:3004. The app starts with sample data. **Reset demo** at the bottom of the page brings it back.

If you open `index.html` without the server, the app still works but saves in the browser instead of the database.

## Database

The data is saved in a SQLite file, `data/app.db`, which is made the first time you start the app. It is not part of this repository.

- `students`: ID, name and department
- `marks`: one row per student and course, from 0 to 100
- `attendance`: one row per student and week

The page sends its data to `/api/state` after each change, and the server saves it to these tables in one transaction. `meta` holds a version number, so an old tab cannot overwrite newer data. The app has one shared set of data and no user accounts, and the server only answers on your own computer.

## Files

- `index.html`, `students.js`: the page, its screens and logic
- `kit.js`, `kit.css`: helpers and base styles
- `server.js`: the web server and API
- `schema.sql`, `db.js`: the tables, and the code that reads and writes them
- `test/`: tests, run with `npm test`

## About

Owner: [atikurNSU](https://github.com/atikurNSU)

All students are fictional.

## License

[MIT](LICENSE)
