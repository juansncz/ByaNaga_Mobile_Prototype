import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Todo } from './entities/todo.entity'; // Make sure this path matches your project
import { CreateTodoDto } from './dto/create-todo.dto';
import { UpdateTodoDto } from './dto/update-todo.dto';

@Injectable()
export class TodosService {
  constructor(
    @InjectRepository(Todo)
    private todoRepository: Repository<Todo>,
  ) {}

  // CREATE (POST)
  async create(createTodoDto: CreateTodoDto) {
    const newTodo = this.todoRepository.create(createTodoDto);
    return await this.todoRepository.save(newTodo);
  }

  // READ ALL (GET)
  async findAll(): Promise<Todo[]> {
    return await this.todoRepository.find();
  }

  // READ ONE (GET :id)
  async findOne(id: number) {
    return await this.todoRepository.findOneBy({ id });
  }

  // UPDATE (PATCH/PUT)
 async update(id: number, updateTodoDto: UpdateTodoDto) {
  // 1. Perform the update in MySQL
  await this.todoRepository.update(id, updateTodoDto); 
  
  // 2. IMPORTANT: Fetch the updated task to send back to Flutter
  return await this.todoRepository.findOneBy({ id }); 
}

  // DELETE
  async remove(id: number) {
    await this.todoRepository.delete(id);
    return { deleted: true };
  }
}