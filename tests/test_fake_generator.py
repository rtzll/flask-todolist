from app.models import Todo, TodoList, User
from utils.fake_generator import FakeGenerator


def test_generate_demo_data(app):
    # FakeGenerator resets the database. Only run it on the in-memory test DB.
    assert app.config["SQLALCHEMY_DATABASE_URI"] == "sqlite:///:memory:"
    FakeGenerator().start(count=2)

    users = User.query.all()
    assert len({user.username for user in users}) == 2
    assert all(user.email == f"{user.username}@example.com" for user in users)
    assert users[0].verify_password("correcthorsebatterystaple")
    assert TodoList.query.count() == 8
    assert Todo.query.count() == 32
    for todo in Todo.query.all():
        assert todo.creator == todo.todolist.creator
        assert todo.description
