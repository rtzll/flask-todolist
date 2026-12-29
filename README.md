# Flask-Todolist

Flask-Todolist is a simple To Do List web application with the most basic
features of most web apps, i.e. accounts/login, API and (somewhat) interactive
UI.

---

CSS | [Skeleton](http://getskeleton.com/) JS | [jQuery](https://jquery.com/)

I've also build a quite similar app in Django:
https://github.com/rtzll/django-todolist

## Explore

**What happens when you check off a todo?**

[Checkbox](app/templates/todolist.html#L30) → [jQuery](app/static/js/todolist.js#L37) → [Flask API](app/api/views.py#L157) → [SQLAlchemy](app/models.py#L266)

### Docker

With Docker Compose, run:

    docker compose build
    docker compose up

And the application will run on http://localhost:8000/

(It's serving the app using [gunicorn](http://gunicorn.org/) which you would use
for deployment, instead of just running `flask run`.)

### Manually

If you prefer to run it directly on your local machine, you can use
[uv](https://docs.astral.sh/uv/) for dependency management.

    uv sync --locked
    APP_CONFIG=development FLASK_APP=todolist.py uv run --locked flask run

To **replace all data in the development database** with sample data, run:

    APP_CONFIG=development uv run --locked flask fill-db

To run the test suite:

    uv run --locked pytest -v

To run type checks:

    uv run --locked ty check

You can also use [just](https://github.com/casey/just) for common tasks:

    just check    # run security, lint, format check, typecheck, deps, and tests
    just test
    just lint
    just fix      # auto-fix lint and format issues
    just update   # upgrade all dependencies

To run the test suite using Docker:

    docker compose --profile test run --build --rm tests

Now you can browse the API: http://localhost:5000/api/users

Pick a user, login as the user. Default password after `fill-db` is
_correcthorsebatterystaple_. Click around, there is not too much, but I like the
overview under: http://localhost:5000/todolists (You must be logged in to see
it.)

## Dependency updates

Use uv 0.14.0 or later. This project installs wheels only and waits three
days before resolving new releases. Run `just update`, review the `uv.lock`
diff, then run `just check`. Dependabot checks Python packages, GitHub
Actions and the Python base image weekly with a seven-day cooldown for
version updates.

`just security` runs zizmor offline on CI, Dependabot and the Git hooks.
To install the hooks locally, run `uv run --locked prek install`.

Dependabot cannot verify release dates on `ghcr.io`. Update uv manually
once the stable release and image are at least seven days old. Verify the
Linux x86-64 archive checksum and the multi-platform image digest, then
update the version and pins in `.github/workflows/ci.yml` and `Dockerfile`
together. CI checks the production image and runs the development image's
tests with networking disabled after the build.

## Extensions

In the process of this project I used a couple of extensions.

| Usage       | Flask-Extension                                                 |
| ----------- | --------------------------------------------------------------- |
| Model & ORM | [Flask-SQLAlchemy](http://flask-sqlalchemy.pocoo.org/latest/)   |
| Migration   | [Flaks-Migrate](http://flask-migrate.readthedocs.io/en/latest/) |
| Forms       | [Flask-WTF](https://flask-wtf.readthedocs.org/en/latest/)       |
| Login       | [Flask-Login](https://flask-login.readthedocs.org/en/latest/)   |
| Testing     | [Flask-Testing](https://pythonhosted.org/Flask-Testing/)        |

I tried out some more, but for the scope of this endeavor the above mentioned
extensions sufficed.
