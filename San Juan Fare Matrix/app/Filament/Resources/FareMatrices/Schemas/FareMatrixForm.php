<?php

namespace App\Filament\Resources\FareMatrices\Schemas;

use Filament\Forms\Components\Select;
use Filament\Forms\Components\TextInput;
use Filament\Schemas\Schema;

class FareMatrixForm
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextInput::make('origin')
                    ->label('Origin')
                    ->default('San Juan')
                    ->disabled()
                    ->dehydrated()
                    ->required()
                    ->helperText('Origin is fixed to San Juan'),
                    
                TextInput::make('destination')
                    ->label('Destination')
                    ->required()
                    ->helperText('Enter the destination from San Juan'),
                    
                TextInput::make('regular_fare')
                    ->label('Regular Fare (₱)')
                    ->numeric()
                    ->step(0.01)
                    ->minValue(0)
                    ->required()
                    ->live(onBlur: true)
                    ->afterStateUpdated(function ($state, callable $set) {
                        if ($state) {
                            // Auto-calculate discounted fares (20% discount)
                            $discountedFare = $state * 0.8;
                            $set('student_fare', number_format($discountedFare, 2, '.', ''));
                            $set('senior_fare', number_format($discountedFare, 2, '.', ''));
                            $set('pwd_fare', number_format($discountedFare, 2, '.', ''));
                        }
                    }),
                    
                TextInput::make('student_fare')
                    ->label('Student Fare (₱)')
                    ->numeric()
                    ->step(0.01)
                    ->minValue(0)
                    ->required()
                    ->helperText('20% discount from regular fare'),
                    
                TextInput::make('senior_fare')
                    ->label('Senior Citizen Fare (₱)')
                    ->numeric()
                    ->step(0.01)
                    ->minValue(0)
                    ->required()
                    ->helperText('20% discount from regular fare'),
                    
                TextInput::make('pwd_fare')
                    ->label('PWD Fare (₱)')
                    ->numeric()
                    ->step(0.01)
                    ->minValue(0)
                    ->required()
                    ->helperText('20% discount from regular fare'),
            ]);
    }
}
