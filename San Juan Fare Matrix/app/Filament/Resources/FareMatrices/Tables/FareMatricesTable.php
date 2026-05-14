<?php

namespace App\Filament\Resources\FareMatrices\Tables;

use Filament\Actions\BulkActionGroup;
use Filament\Actions\DeleteBulkAction;
use Filament\Actions\EditAction;
use Filament\Actions\ViewAction;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;

class FareMatricesTable
{
    public static function configure(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('origin')
                    ->label('Origin')
                    ->searchable()
                    ->sortable(),
                    
                TextColumn::make('destination')
                    ->label('Destination')
                    ->searchable()
                    ->sortable(),
                    
                TextColumn::make('regular_fare')
                    ->label('Regular Fare')
                    ->money('PHP')
                    ->sortable(),
                    
                TextColumn::make('student_fare')
                    ->label('Student Fare')
                    ->money('PHP')
                    ->sortable(),
                    
                TextColumn::make('senior_fare')
                    ->label('Senior Fare')
                    ->money('PHP')
                    ->sortable(),
                    
                TextColumn::make('pwd_fare')
                    ->label('PWD Fare')
                    ->money('PHP')
                    ->sortable(),
                    
                TextColumn::make('created_at')
                    ->label('Created')
                    ->dateTime()
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),
                    
                TextColumn::make('updated_at')
                    ->label('Updated')
                    ->dateTime()
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),
            ])
            ->filters([
                //
            ])
            ->recordActions([
                ViewAction::make(),
                EditAction::make(),
            ])
            ->toolbarActions([
                BulkActionGroup::make([
                    DeleteBulkAction::make(),
                ]),
            ])
            ->defaultSort('destination');
    }
}
