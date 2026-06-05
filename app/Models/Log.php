<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Laravel\Sanctum\HasApiTokens;


class Log extends Model
{
    use HasFactory;
    use HasApiTokens;


    protected $table = 'log';

    protected $fillable =[
        'tanggal',
        'tabel',
        'aksi',
        'user',
        'ip',
        'keterangan',
        'serial',
    ];
}
