import { Injectable } from '@nestjs/common';

@Injectable()
export class AppService {
  // Our temporary "database"
  private todos = [
    { id: 1, title: 'Learn Flutter CRUD', isCompleted: false },
  ];

  findAll() {
    return this.todos;
  }

  create(title: string) {
    const newTodo = { id: Date.now(), title, isCompleted: false };
    this.todos.push(newTodo);
    return newTodo;
  }

  update(id: number, isCompleted: boolean) {
    const index = this.todos.findIndex((t) => t.id === id);
    if (index !== -1) {
      this.todos[index].isCompleted = isCompleted;
      return this.todos[index];
    }
  }

  remove(id: number) {
    this.todos = this.todos.filter((t) => t.id !== id);
    return { deleted: true };
  }
}