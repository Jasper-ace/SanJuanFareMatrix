<?php

namespace App\Filament\Resources\FareMatrices\Pages;

use App\Filament\Resources\FareMatrices\FareMatrixResource;
use Filament\Actions\DeleteAction;
use Filament\Actions\ViewAction;
use Filament\Resources\Pages\EditRecord;

class EditFareMatrix extends EditRecord
{
    protected static string $resource = FareMatrixResource::class;

    protected function getHeaderActions(): array
    {
        return [
            ViewAction::make(),
            DeleteAction::make(),
        ];
    }
}
