<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Laravel\Sanctum\HasApiTokens;

class TransaksiPembelianModel extends Model
{
     use HasFactory;
    use HasApiTokens;
    public $timestamps = false;
    protected $table = "tb_transaksi_pembelian";

      protected $fillable = [
          'id', 'keterangan', 'total', 'id_pembeli','status_bayar','created_at'
      ];

}
