<?php

namespace App\Filament\Resources\FareMatrices\Pages;

use App\Filament\Resources\FareMatrices\FareMatrixResource;
use Filament\Actions\EditAction;
use Filament\Resources\Pages\ViewRecord;

class ViewFareMatrix extends ViewRecord
{
    protected static string $resource = FareMatrixResource::class;

    protected function getHeaderActions(): array
    {
        return [
            EditAction::make(),
        ];
    }
}
