import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { TodosModule } from './todos/todos.module';
import { Todo } from './todos/entities/todo.entity';

@Module({
  imports: [
    TypeOrmModule.forRoot({
      type: 'mysql',
      host: '127.0.0.1',
      port: 3306,
      username: 'root',
      password: 'NewPassword123', // Your new password
      database: 'todo_db',
      entities: [Todo],
      synchronize: true, // This creates the 'todo' table automatically
    }),
    TodosModule,
  ],
})
export class AppModule {}