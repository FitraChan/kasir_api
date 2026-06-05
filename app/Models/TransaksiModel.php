<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Laravel\Sanctum\HasApiTokens;

class TransaksiModel extends Model
{
     use HasFactory;
    use HasApiTokens;
    public $timestamps = true;
    protected $table = "tb_transaksi";

      protected $fillable = [
          'id', 'tgl_trans', 'kode', 'keterangan', 'jumlah', 'debet', 'kredit', 'user_id', 'saldo', 'isLock', 'created_at', 'updated_at', 'bidang_id','qty','status_bayar','id_penerimaan','id_pengeluaran','isClosing',
      ];

}
