<?php

namespace App\Filament\Resources\FareMatrices;

use App\Filament\Resources\FareMatrices\Pages\CreateFareMatrix;
use App\Filament\Resources\FareMatrices\Pages\EditFareMatrix;
use App\Filament\Resources\FareMatrices\Pages\ListFareMatrices;
use App\Filament\Resources\FareMatrices\Pages\ViewFareMatrix;
use App\Filament\Resources\FareMatrices\Schemas\FareMatrixForm;
use App\Filament\Resources\FareMatrices\Schemas\FareMatrixInfolist;
use App\Filament\Resources\FareMatrices\Tables\FareMatricesTable;
use App\Models\FareMatrix;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Tables\Table;

class FareMatrixResource extends Resource
{
    protected static ?string $model = FareMatrix::class;

    protected static ?string $navigationLabel = 'Fare Matrix';

    protected static ?string $recordTitleAttribute = 'destination';

    public static function form(Schema $schema): Schema
    {
        return FareMatrixForm::configure($schema);
    }

    public static function infolist(Schema $schema): Schema
    {
        return FareMatrixInfolist::configure($schema);
    }

    public static function table(Table $table): Table
    {
        return FareMatricesTable::configure($table);
    }

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => ListFareMatrices::route('/'),
            'create' => CreateFareMatrix::route('/create'),
            'view' => ViewFareMatrix::route('/{record}'),
            'edit' => EditFareMatrix::route('/{record}/edit'),
        ];
    }
}
