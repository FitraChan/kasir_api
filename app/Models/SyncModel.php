<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class SyncModel extends Model
{
     use HasFactory;
     protected $table="tb_sync";
     public $timestamps = true;
     protected $fillable=['id','user_id', 'name', 'email', 'gender', 'created_at', 'updated_at'];
}
