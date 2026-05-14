<?php

namespace App\Filament\Resources\FareMatrices\Pages;

use App\Filament\Resources\FareMatrices\FareMatrixResource;
use Filament\Actions\CreateAction;
use Filament\Resources\Pages\ListRecords;

class ListFareMatrices extends ListRecords
{
    protected static string $resource = FareMatrixResource::class;

    protected function getHeaderActions(): array
    {
        return [
            CreateAction::make(),
        ];
    }
}
