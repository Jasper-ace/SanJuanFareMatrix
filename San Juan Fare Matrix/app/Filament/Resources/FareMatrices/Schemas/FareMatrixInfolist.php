<?php

namespace App\Filament\Resources\FareMatrices\Schemas;

use Filament\Infolists\Components\TextEntry;
use Filament\Schemas\Schema;

class FareMatrixInfolist
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextEntry::make('origin')
                    ->label('Origin'),
                    
                TextEntry::make('destination')
                    ->label('Destination'),
                    
                TextEntry::make('regular_fare')
                    ->label('Regular Fare')
                    ->money('PHP'),
                    
                TextEntry::make('student_fare')
                    ->label('Student Fare')
                    ->money('PHP'),
                    
                TextEntry::make('senior_fare')
                    ->label('Senior Citizen Fare')
                    ->money('PHP'),
                    
                TextEntry::make('pwd_fare')
                    ->label('PWD Fare')
                    ->money('PHP'),
                    
                TextEntry::make('created_at')
                    ->label('Created At')
                    ->dateTime(),
                    
                TextEntry::make('updated_at')
                    ->label('Updated At')
                    ->dateTime(),
            ]);
    }
}
