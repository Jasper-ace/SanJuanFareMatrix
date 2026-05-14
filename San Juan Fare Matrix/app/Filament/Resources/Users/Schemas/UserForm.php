<?php

namespace App\Filament\Resources\Users\Schemas;

use Filament\Forms\Components\DateTimePicker;
use Filament\Forms\Components\Select;
use Filament\Forms\Components\TextInput;
use Filament\Forms\Components\Toggle;
use Filament\Schemas\Schema;

class UserForm
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextInput::make('full_name')
                    ->label('First Name')
                    ->required(),
                    
                TextInput::make('last_name')
                    ->label('Last Name')
                    ->required(),
                    
                TextInput::make('email')
                    ->label('Email Address')
                    ->email()
                    ->required(),
                    
                Select::make('passenger_type')
                    ->label('Passenger Type')
                    ->options([
                        'regular' => 'Regular',
                        'student' => 'Student',
                        'senior_citizen' => 'Senior Citizen',
                        'pwd' => 'PWD',
                    ])
                    ->required()
                    ->default('regular'),
                    
                Toggle::make('is_admin')
                    ->label('Admin User')
                    ->helperText('Admin users can only access the web admin panel, not the mobile app')
                    ->default(false),
                    
                DateTimePicker::make('email_verified_at')
                    ->label('Email Verified At'),
                    
                TextInput::make('password')
                    ->password()
                    ->required()
                    ->hiddenOn('edit'),
            ]);
    }
}
