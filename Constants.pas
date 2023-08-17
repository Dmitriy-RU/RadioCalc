unit Constants;

interface
uses
    SysUtils;
const
    Re              =   6378.145;   //Earth radius in km
    Ro              =   42035;      //Radius of satellite orbit
    light_velocity  =   2.998e8;    //m/s
    k_Boltzmann     =   -228.6;     //dBW/K/Hz
    Mju             =   3.9860125e5; //km
    RoundToRange    =   -5;
    TxEfficiency    =   0.6;
    RxEfficiency    =   0.6;

    FloatFormat                 =   ffFixed;
    Precision                   =   18;
    Digits                      =   5;


resourcestring
    SdBAbsTitle     =   'Перевод абсолютных величин в относительные';
    SGMaxTitle      =   'Расчет коэффициента усиления антенны';
    SFreqWaveTitle  =   'Перевод длины волны в частоту и обратно';
    STheta3dBTitle  =   'Расчет ширины диаграммы направленности по уровню половинной мощности';
    SSpreadLossTitle=   'Расчет потерь распространения';
    SGRelTitle      =   'Расчет внеосевого усиления';
    SPathLossTitle  =   'Расчет потерь распространения в свободном пространстве';
    SGdivTTitle     =   'Расчет добротности';
    SNoiseTempTitle =   'Расчет шумовой температуры';
    SCdivNTitle     =   'Расчет отношения сигнал/шум';
    SPeriodTitle    =   'Расчет периода обращения спутника';
    SAnglesTitle    =   'Углы видимости со спутника и земной точки';
    SGHz            =   'ГГц';
    SMHz            =   'МГц';
    SKHz            =   'КГц';
    SHz             =   'Гц';
    SESLatIs        =   'Широта земной станции:';
    SArcOfVisibility=   'Дуга видимости:';
    SDegrees        =   'Град.';    
//
    SGRelError      =   'Ошибка в расчетах GRel.  Аргумент <0 или >180';
    SArticle22Error =   'Ошибка в расчетах Article22.  Аргумент <0 или >180';
    SAzimuthError   =   'Азимут не может быть определен';
    SGmaxEfficiencyConvertError =   'Значение КИП должно быть 0< x <1';       
//
    SArticle21ReportAngle       =   'Угол прихода над горизонтальной плоскостью';
    SArticle21ReportCalcGain    =   'Расчитанная ППМ';
    SArticle21ReportLimit       =   'Ограничение ППМ из таблицы';
    SArticle21ReportExceeding   =   'Превышение';
    SArticle21ReportNoLimits    =   '- в данном диапазоне по Статье 21 РР нет ограничений ППМ на данную службу';
//
    SAzimuthElevationStnLat     =   'Широта ЗС:';
    SAzimuthElevationStnLong    =   'Долгота ЗС:';
    SAzimuthElevationSatPos     =   'Долгота ИСЗ:';
    SAzimuthElevationElevation  =   'Угол места:';
    SAzimuthElevationAzimuth    =   'Азимут:';
    SAzimuthElevationSatLong    =   'Позиция на ГСО:';
    SAzimuthElevationUnknown    =   'по заданным ИД не существует';
//
    SRec524_9Unknown            =   'Для данного значения угла в Рекомендации 524-9 РР пределы ЭИИМ не определены.';
    SArticle22Unknown           =   'Для данного значения угла в Статье 22 РР пределы ЭИИМ не определены.';
//
    SHelpFile                   =   'RadioCalculations.hlp';


implementation
end.
