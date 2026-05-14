<?php

namespace App\Filament\Resources\Users\Schemas;

use Filament\Infolists\Components\IconEntry;
use Filament\Infolists\Components\TextEntry;
use Filament\Schemas\Schema;

class UserInfolist
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextEntry::make('name')
                    ->label('Full Name'),
                    
                TextEntry::make('email')
                    ->label('Email Address'),
                    
                TextEntry::make('passenger_type')
                    ->label('Passenger Type')
                    ->badge()
                    ->color(fn (string $state): string => match ($state) {
                        'regular' => 'gray',
                        'student' => 'success',
                        'senior_citizen' => 'warning',
                        'pwd' => 'danger',
                        default => 'gray',
                    })
                    ->formatStateUsing(fn (string $state): string => match ($state) {
                        'regular' => 'Regular',
                        'student' => 'Student',
                        'senior_citizen' => 'Senior Citizen',
                        'pwd' => 'PWD',
                        default => $state,
                    }),
                    
                IconEntry::make('is_admin')
                    ->label('Admin User')
                    ->boolean()
                    ->trueIcon('heroicon-o-shield-check')
                    ->falseIcon('heroicon-o-user')
                    ->trueColor('danger')
                    ->falseColor('gray'),
                    
                TextEntry::make('email_verified_at')
                    ->label('Email Verified At')
                    ->dateTime()
                    ->placeholder('Not verified'),
                    
                TextEntry::make('created_at')
                    ->label('Registered At')
                    ->dateTime(),
                    
                TextEntry::make('updated_at')
                    ->label('Last Updated')
                    ->dateTime(),
            ]);
    }
}
