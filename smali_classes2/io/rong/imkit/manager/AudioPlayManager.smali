.class public Lio/rong/imkit/manager/AudioPlayManager;
.super Ljava/lang/Object;
.source "AudioPlayManager.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/manager/AudioPlayManager$SingletonHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AudioPlayManager"


# instance fields
.field private _playListener:Lio/rong/imkit/manager/IAudioPlayListener;

.field private _powerManager:Landroid/os/PowerManager;

.field private _sensor:Landroid/hardware/Sensor;

.field private _sensorManager:Landroid/hardware/SensorManager;

.field private _wakeLock:Landroid/os/PowerManager$WakeLock;

.field private afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private isVOIPMode:Z

.field private mAudioManager:Landroid/media/AudioManager;

.field private mMediaPlayer:Landroid/media/MediaPlayer;

.field private mUriPlaying:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 301
    iput-boolean v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->isVOIPMode:Z

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/manager/AudioPlayManager;)Landroid/media/AudioManager;
    .locals 0

    .line 20
    iget-object p0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imkit/manager/AudioPlayManager;)Landroid/media/AudioManager$OnAudioFocusChangeListener;
    .locals 0

    .line 20
    iget-object p0, p0, Lio/rong/imkit/manager/AudioPlayManager;->afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    return-object p0
.end method

.method static synthetic access$102(Lio/rong/imkit/manager/AudioPlayManager;Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioManager$OnAudioFocusChangeListener;
    .locals 0

    .line 20
    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    return-object p1
.end method

.method static synthetic access$200(Lio/rong/imkit/manager/AudioPlayManager;)Lio/rong/imkit/manager/IAudioPlayListener;
    .locals 0

    .line 20
    iget-object p0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    return-object p0
.end method

.method static synthetic access$202(Lio/rong/imkit/manager/AudioPlayManager;Lio/rong/imkit/manager/IAudioPlayListener;)Lio/rong/imkit/manager/IAudioPlayListener;
    .locals 0

    .line 20
    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    return-object p1
.end method

.method static synthetic access$300(Lio/rong/imkit/manager/AudioPlayManager;)Landroid/net/Uri;
    .locals 0

    .line 20
    iget-object p0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mUriPlaying:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$400(Lio/rong/imkit/manager/AudioPlayManager;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->reset()V

    return-void
.end method

.method public static getInstance()Lio/rong/imkit/manager/AudioPlayManager;
    .locals 1

    .line 38
    sget-object v0, Lio/rong/imkit/manager/AudioPlayManager$SingletonHolder;->sInstance:Lio/rong/imkit/manager/AudioPlayManager;

    return-object v0
.end method

.method private muteAudioFocus(Landroid/media/AudioManager;Z)V
    .locals 2

    if-eqz p2, :cond_0

    .line 281
    iget-object p2, p0, Lio/rong/imkit/manager/AudioPlayManager;->afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v0, 0x3

    const/4 v1, 0x2

    invoke-virtual {p1, p2, v0, v1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    goto :goto_0

    .line 283
    :cond_0
    iget-object p2, p0, Lio/rong/imkit/manager/AudioPlayManager;->afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {p1, p2}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    const/4 p1, 0x0

    .line 284
    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    :goto_0
    return-void
.end method

.method private replay()V
    .locals 2

    .line 128
    :try_start_0
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 129
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 130
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 131
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mUriPlaying:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 132
    iget-object v1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    .line 133
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Lio/rong/imkit/manager/AudioPlayManager$3;

    invoke-direct {v1, p0}, Lio/rong/imkit/manager/AudioPlayManager$3;-><init>(Lio/rong/imkit/manager/AudioPlayManager;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 146
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 148
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private reset()V
    .locals 0

    .line 239
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->resetMediaPlayer()V

    .line 240
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->resetAudioPlayManager()V

    return-void
.end method

.method private resetAudioPlayManager()V
    .locals 2

    .line 244
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 245
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setMode(I)V

    .line 246
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-direct {p0, v0, v1}, Lio/rong/imkit/manager/AudioPlayManager;->muteAudioFocus(Landroid/media/AudioManager;Z)V

    .line 248
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_sensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_1

    .line 249
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->setScreenOn()V

    .line 250
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_sensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :cond_1
    const/4 v0, 0x0

    .line 252
    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_sensorManager:Landroid/hardware/SensorManager;

    .line 253
    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_sensor:Landroid/hardware/Sensor;

    .line 254
    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_powerManager:Landroid/os/PowerManager;

    .line 255
    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    .line 256
    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 257
    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mUriPlaying:Landroid/net/Uri;

    .line 258
    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    return-void
.end method

.method private resetMediaPlayer()V
    .locals 1

    .line 262
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 264
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 265
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 266
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 267
    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 269
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private setScreenOff()V
    .locals 3

    .line 105
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    .line 106
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_powerManager:Landroid/os/PowerManager;

    const/16 v1, 0x20

    const-string v2, "AudioPlayManager"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 108
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_1

    .line 109
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    :cond_1
    return-void
.end method

.method private setScreenOn()V
    .locals 2

    .line 114
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_wakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 116
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_wakeLock:Landroid/os/PowerManager$WakeLock;

    :cond_0
    return-void
.end method


# virtual methods
.method public getPlayingUri()Landroid/net/Uri;
    .locals 1

    .line 275
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mUriPlaying:Landroid/net/Uri;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    :goto_0
    return-object v0
.end method

.method public isInNormalMode(Landroid/content/Context;)Z
    .locals 1

    .line 295
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    if-nez v0, :cond_0

    .line 296
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    .line 298
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/media/AudioManager;->getMode()I

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isInVOIPMode(Landroid/content/Context;)Z
    .locals 0

    .line 303
    iget-boolean p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->isVOIPMode:Z

    return p1
.end method

.method public isPlaying()Z
    .locals 1

    .line 310
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 8

    .line 44
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 45
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSensorChanged. range:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, "; max range:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v3}, Landroid/hardware/Sensor;->getMaximumRange()F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AudioPlayManager"

    invoke-static {v3, v2}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    iget-object v2, p0, Lio/rong/imkit/manager/AudioPlayManager;->_sensor:Landroid/hardware/Sensor;

    if-eqz v2, :cond_8

    iget-object v2, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 50
    :cond_0
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_6

    .line 51
    iget-object p1, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {p1}, Landroid/hardware/Sensor;->getMaximumRange()F

    move-result p1

    const/4 v2, 0x3

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_2

    .line 53
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1}, Landroid/media/AudioManager;->getMode()I

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 54
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1, v1}, Landroid/media/AudioManager;->setMode(I)V

    .line 55
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1, v3}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    .line 56
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p1

    .line 58
    :try_start_0
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 59
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 60
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 61
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mUriPlaying:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 62
    iget-object v1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    .line 63
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Lio/rong/imkit/manager/AudioPlayManager$1;

    invoke-direct {v1, p0, p1}, Lio/rong/imkit/manager/AudioPlayManager$1;-><init>(Lio/rong/imkit/manager/AudioPlayManager;I)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 69
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    new-instance v0, Lio/rong/imkit/manager/AudioPlayManager$2;

    invoke-direct {v0, p0}, Lio/rong/imkit/manager/AudioPlayManager$2;-><init>(Lio/rong/imkit/manager/AudioPlayManager;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnSeekCompleteListener(Landroid/media/MediaPlayer$OnSeekCompleteListener;)V

    .line 75
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 77
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 80
    :goto_0
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->setScreenOn()V

    goto :goto_2

    .line 82
    :cond_2
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->setScreenOff()V

    .line 83
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0xb

    if-lt p1, v0, :cond_4

    .line 84
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1}, Landroid/media/AudioManager;->getMode()I

    move-result p1

    if-ne p1, v2, :cond_3

    return-void

    .line 85
    :cond_3
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1, v2}, Landroid/media/AudioManager;->setMode(I)V

    goto :goto_1

    .line 87
    :cond_4
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1}, Landroid/media/AudioManager;->getMode()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    return-void

    .line 88
    :cond_5
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setMode(I)V

    .line 90
    :goto_1
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1, v1}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    .line 91
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->replay()V

    goto :goto_2

    :cond_6
    float-to-double v4, v0

    const-wide/16 v6, 0x0

    cmpl-double p1, v4, v6

    if-lez p1, :cond_8

    .line 95
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1}, Landroid/media/AudioManager;->getMode()I

    move-result p1

    if-nez p1, :cond_7

    return-void

    .line 96
    :cond_7
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1, v1}, Landroid/media/AudioManager;->setMode(I)V

    .line 97
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1, v3}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    .line 98
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->setScreenOn()V

    :cond_8
    :goto_2
    return-void
.end method

.method public setInVoipMode(Z)V
    .locals 0

    .line 306
    iput-boolean p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->isVOIPMode:Z

    return-void
.end method

.method public setPlayListener(Lio/rong/imkit/manager/IAudioPlayListener;)V
    .locals 0

    .line 228
    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    return-void
.end method

.method public startPlay(Landroid/content/Context;Landroid/net/Uri;Lio/rong/imkit/manager/IAudioPlayListener;)V
    .locals 2

    if-eqz p1, :cond_5

    if-nez p2, :cond_0

    goto/16 :goto_1

    .line 158
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mUriPlaying:Landroid/net/Uri;

    if-eqz v1, :cond_1

    .line 159
    invoke-interface {v0, v1}, Lio/rong/imkit/manager/IAudioPlayListener;->onStop(Landroid/net/Uri;)V

    .line 161
    :cond_1
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->resetMediaPlayer()V

    .line 163
    new-instance v0, Lio/rong/imkit/manager/AudioPlayManager$4;

    invoke-direct {v0, p0}, Lio/rong/imkit/manager/AudioPlayManager$4;-><init>(Lio/rong/imkit/manager/AudioPlayManager;)V

    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->afChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 180
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_powerManager:Landroid/os/PowerManager;

    .line 181
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    .line 182
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v0

    const/4 v1, 0x3

    if-nez v0, :cond_2

    .line 183
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->_sensorManager:Landroid/hardware/SensorManager;

    .line 184
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->_sensorManager:Landroid/hardware/SensorManager;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->_sensor:Landroid/hardware/Sensor;

    .line 185
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->_sensorManager:Landroid/hardware/SensorManager;

    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_sensor:Landroid/hardware/Sensor;

    invoke-virtual {p1, p0, v0, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 187
    :cond_2
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mAudioManager:Landroid/media/AudioManager;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lio/rong/imkit/manager/AudioPlayManager;->muteAudioFocus(Landroid/media/AudioManager;Z)V

    .line 189
    iput-object p3, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    .line 190
    iput-object p2, p0, Lio/rong/imkit/manager/AudioPlayManager;->mUriPlaying:Landroid/net/Uri;

    .line 191
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 192
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    new-instance p3, Lio/rong/imkit/manager/AudioPlayManager$5;

    invoke-direct {p3, p0}, Lio/rong/imkit/manager/AudioPlayManager$5;-><init>(Lio/rong/imkit/manager/AudioPlayManager;)V

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 202
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    new-instance p3, Lio/rong/imkit/manager/AudioPlayManager$6;

    invoke-direct {p3, p0}, Lio/rong/imkit/manager/AudioPlayManager$6;-><init>(Lio/rong/imkit/manager/AudioPlayManager;)V

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 209
    new-instance p1, Ljava/io/FileInputStream;

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 210
    iget-object p3, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    .line 211
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 213
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    .line 214
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 215
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    if-eqz p1, :cond_4

    .line 216
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    iget-object p3, p0, Lio/rong/imkit/manager/AudioPlayManager;->mUriPlaying:Landroid/net/Uri;

    invoke-interface {p1, p3}, Lio/rong/imkit/manager/IAudioPlayListener;->onStart(Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 218
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 219
    iget-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    if-eqz p1, :cond_3

    .line 220
    invoke-interface {p1, p2}, Lio/rong/imkit/manager/IAudioPlayListener;->onStop(Landroid/net/Uri;)V

    const/4 p1, 0x0

    .line 221
    iput-object p1, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    .line 223
    :cond_3
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->reset()V

    :cond_4
    :goto_0
    return-void

    :cond_5
    :goto_1
    const-string p1, "AudioPlayManager"

    const-string p2, "startPlay context or audioUri is null."

    .line 154
    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public stopPlay()V
    .locals 2

    .line 232
    iget-object v0, p0, Lio/rong/imkit/manager/AudioPlayManager;->_playListener:Lio/rong/imkit/manager/IAudioPlayListener;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/rong/imkit/manager/AudioPlayManager;->mUriPlaying:Landroid/net/Uri;

    if-eqz v1, :cond_0

    .line 233
    invoke-interface {v0, v1}, Lio/rong/imkit/manager/IAudioPlayListener;->onStop(Landroid/net/Uri;)V

    .line 235
    :cond_0
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioPlayManager;->reset()V

    return-void
.end method
