import { Controller, Get, Post, Put, Delete, Body, Param } from '@nestjs/common';
import { AppService } from './app.service';

@Controller('todos') // This ensures the URL is http://localhost:3000/todos
export class AppController {
  constructor(private readonly appService: AppService) {}

  @Get()
  getAll() {
    return this.appService.findAll();
  }

  @Post()
  create(@Body('title') title: string) {
    return this.appService.create(title);
  }

  @Put(':id')
  update(@Param('id') id: string, @Body('isCompleted') isCompleted: boolean) {
    return this.appService.update(Number(id), isCompleted);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.appService.remove(Number(id));
  }
}