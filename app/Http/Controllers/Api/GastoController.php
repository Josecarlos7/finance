<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Gasto;
use App\Traits\ApiResponse;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Tymon\JWTAuth\Facades\JWTAuth;

class GastoController extends Controller
{
    use ApiResponse;

    public function index()
    {
        $gastos = Gasto::all();
        return $this->successResponse($gastos);
    }

    public function store(Request $request)
    {
        Carbon::setLocale('es');
        if ($request->FEC_GST) {
            $fechaActual = Carbon::parse($request->FEC_GST);
            $numeroMes = Carbon::parse($request->FEC_GST)->month;
            $gestion = Carbon::parse($request->FEC_GST)->year;
            $literalMes = Carbon::parse($request->FEC_GST)->isoFormat('MMMM');
            $fechaFormat = $fechaActual->format('Y-m-d');
            $horaFormat = Carbon::now()->format('H:i:s');
        } else {
            $fechaActual = Carbon::now();
            $numeroMes = Carbon::now()->month;
            $gestion = Carbon::now()->year;
            $literalMes = Carbon::now()->isoFormat('MMMM');
            $fechaFormat = $fechaActual->format('Y-m-d');
            $horaFormat = $fechaActual->format('H:i:s');
        }


        $gasto = new Gasto();
        $gasto->MON_GST = $request->MON_GST;
        $gasto->CPT_GST = $request->CPT_GST;
        $gasto->NUM_MES_GST = $numeroMes;
        $gasto->LIT_MES_GST = strtoupper($literalMes);
        $gasto->GES_GST = $gestion;
        $gasto->FEC_GST = $fechaFormat;
        $gasto->HOR_GST = $horaFormat;
        $gasto->ID_TG = $request->ID_TG;
        $gasto->ID_USU = JWTAuth::user()->ID_USU;
        $gasto->save();
        return $this->successResponse($gasto, 'Gasto creado exitosamente');
    }

    public function show(Request $request)
    {
        $gasto = Gasto::find($request->ID_GST);
        if (!$gasto) {
            return $this->errorResponse('Gasto no encontrado');
        }
        return $this->successResponse($gasto);
    }
}
