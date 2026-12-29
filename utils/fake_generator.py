import random
from datetime import UTC

from faker import Faker
from sqlalchemy import select

from app import db
from app.models import Todo, TodoList, User


class FakeGenerator:
    def __init__(self):
        self.fake = Faker()
        # in case the tables haven't been created already
        db.drop_all()
        db.create_all()

    def generate_fake_date(self):
        return self.fake.date_time_between(start_date="-1y", tzinfo=UTC)

    def generate_fake_users(self, count):
        for _ in range(count):
            username = self.fake.unique.user_name()
            User(
                email=f"{username}@example.com",
                username=username,
                password="correcthorsebatterystaple",
                member_since=self.generate_fake_date(),
            ).save()

    def generate_fake_todolists(self, count):
        # for the creator relation we need users
        users = db.session.execute(select(User)).scalars().all()
        assert users != []
        for _ in range(count):
            TodoList(
                title=self.fake.sentence(nb_words=4),
                creator=random.choice(users).username,
                created_at=self.generate_fake_date(),
            ).save()

    def generate_fake_todo(self, count):
        # for the todolist relation we need todolists
        todolists = db.session.execute(select(TodoList)).scalars().all()
        assert todolists != []
        for _ in range(count):
            todolist = random.choice(todolists)
            todo = Todo(
                description=self.fake.sentence(nb_words=6),
                todolist_id=todolist.id,
                creator=todolist.creator,
                created_at=self.generate_fake_date(),
            ).save()
            if random.choice([True, False]):
                todo.finished()

    def generate_fake_data(self, count):
        # generation must follow this order, as each builds on the previous
        self.generate_fake_users(count)
        self.generate_fake_todolists(count * 4)
        self.generate_fake_todo(count * 16)

    def start(self, count=10):
        self.generate_fake_data(count)
