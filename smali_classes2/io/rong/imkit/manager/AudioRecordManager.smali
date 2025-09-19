.class public Lio/rong/imkit/manager/AudioRecordManager;
.super Ljava/lang/Object;
.source "AudioRecordManager.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/manager/AudioRecordManager$TimerState;,
        Lio/rong/imkit/manager/AudioRecordManager$CancelState;,
        Lio/rong/imkit/manager/AudioRecordManager$SendingState;,
        Lio/rong/imkit/manager/AudioRecordManager$RecordState;,
        Lio/rong/imkit/manager/AudioRecordManager$IdleState;,
        Lio/rong/imkit/manager/AudioRecordManager$SingletonHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AudioRecordManager"


# instance fields
.field private RECORD_INTERVAL:I

.field cancelState:Lio/rong/imkit/manager/IAudioState;

.field idleState:Lio/rong/imkit/manager/IAudioState;

.field private mAfChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mAudioPath:Landroid/net/Uri;

.field private mContext:Landroid/content/Context;

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mCurAudioState:Lio/rong/imkit/manager/IAudioState;

.field private mHandler:Landroid/os/Handler;

.field private mMediaRecorder:Landroid/media/MediaRecorder;

.field private mRecordWindow:Landroid/widget/PopupWindow;

.field private mRootView:Landroid/view/View;

.field private mStateIV:Landroid/widget/ImageView;

.field private mStateTV:Landroid/widget/TextView;

.field private mTargetId:Ljava/lang/String;

.field private mTimerTV:Landroid/widget/TextView;

.field recordState:Lio/rong/imkit/manager/IAudioState;

.field sendingState:Lio/rong/imkit/manager/IAudioState;

.field private smStartRecTime:J

.field timerState:Lio/rong/imkit/manager/IAudioState;


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3c

    .line 40
    iput v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->RECORD_INTERVAL:I

    .line 98
    new-instance v0, Lio/rong/imkit/manager/AudioRecordManager$IdleState;

    invoke-direct {v0, p0}, Lio/rong/imkit/manager/AudioRecordManager$IdleState;-><init>(Lio/rong/imkit/manager/AudioRecordManager;)V

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->idleState:Lio/rong/imkit/manager/IAudioState;

    .line 131
    new-instance v0, Lio/rong/imkit/manager/AudioRecordManager$RecordState;

    invoke-direct {v0, p0}, Lio/rong/imkit/manager/AudioRecordManager$RecordState;-><init>(Lio/rong/imkit/manager/AudioRecordManager;)V

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->recordState:Lio/rong/imkit/manager/IAudioState;

    .line 211
    new-instance v0, Lio/rong/imkit/manager/AudioRecordManager$SendingState;

    invoke-direct {v0, p0}, Lio/rong/imkit/manager/AudioRecordManager$SendingState;-><init>(Lio/rong/imkit/manager/AudioRecordManager;)V

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->sendingState:Lio/rong/imkit/manager/IAudioState;

    .line 228
    new-instance v0, Lio/rong/imkit/manager/AudioRecordManager$CancelState;

    invoke-direct {v0, p0}, Lio/rong/imkit/manager/AudioRecordManager$CancelState;-><init>(Lio/rong/imkit/manager/AudioRecordManager;)V

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->cancelState:Lio/rong/imkit/manager/IAudioState;

    .line 274
    new-instance v0, Lio/rong/imkit/manager/AudioRecordManager$TimerState;

    invoke-direct {v0, p0}, Lio/rong/imkit/manager/AudioRecordManager$TimerState;-><init>(Lio/rong/imkit/manager/AudioRecordManager;)V

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->timerState:Lio/rong/imkit/manager/IAudioState;

    const-string v0, "AudioRecordManager"

    .line 71
    invoke-static {v0, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    .line 74
    :try_start_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 75
    new-instance v1, Lio/rong/imkit/manager/AudioRecordManager$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/manager/AudioRecordManager$1;-><init>(Lio/rong/imkit/manager/AudioRecordManager;)V

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 91
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 94
    :cond_0
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->idleState:Lio/rong/imkit/manager/IAudioState;

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mCurAudioState:Lio/rong/imkit/manager/IAudioState;

    .line 95
    invoke-virtual {v0}, Lio/rong/imkit/manager/IAudioState;->enter()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/manager/AudioRecordManager$1;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioRecordManager;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/os/Handler;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1000(Lio/rong/imkit/manager/AudioRecordManager;)Z
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioRecordManager;->checkAudioTimeLength()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1100(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/widget/ImageView;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1200(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/widget/TextView;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1300(Lio/rong/imkit/manager/AudioRecordManager;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioRecordManager;->stopRec()V

    return-void
.end method

.method static synthetic access$1400(Lio/rong/imkit/manager/AudioRecordManager;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioRecordManager;->sendAudioFile()V

    return-void
.end method

.method static synthetic access$1500(Lio/rong/imkit/manager/AudioRecordManager;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioRecordManager;->destroyView()V

    return-void
.end method

.method static synthetic access$1600(Lio/rong/imkit/manager/AudioRecordManager;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lio/rong/imkit/manager/AudioRecordManager;->setTimeoutView(I)V

    return-void
.end method

.method static synthetic access$1700(Lio/rong/imkit/manager/AudioRecordManager;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioRecordManager;->deleteAudioFile()V

    return-void
.end method

.method static synthetic access$1800(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/media/AudioManager$OnAudioFocusChangeListener;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAfChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    return-object p0
.end method

.method static synthetic access$1802(Lio/rong/imkit/manager/AudioRecordManager;Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioManager$OnAudioFocusChangeListener;
    .locals 0

    .line 37
    iput-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAfChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    return-object p1
.end method

.method static synthetic access$1900(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/media/AudioManager;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioManager:Landroid/media/AudioManager;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/manager/AudioRecordManager;)Landroid/view/View;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/manager/AudioRecordManager;Landroid/view/View;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lio/rong/imkit/manager/AudioRecordManager;->initView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$400(Lio/rong/imkit/manager/AudioRecordManager;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioRecordManager;->setRecordingView()V

    return-void
.end method

.method static synthetic access$500(Lio/rong/imkit/manager/AudioRecordManager;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioRecordManager;->startRec()V

    return-void
.end method

.method static synthetic access$602(Lio/rong/imkit/manager/AudioRecordManager;J)J
    .locals 0

    .line 37
    iput-wide p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->smStartRecTime:J

    return-wide p1
.end method

.method static synthetic access$702(Lio/rong/imkit/manager/AudioRecordManager;Lio/rong/imkit/manager/IAudioState;)Lio/rong/imkit/manager/IAudioState;
    .locals 0

    .line 37
    iput-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mCurAudioState:Lio/rong/imkit/manager/IAudioState;

    return-object p1
.end method

.method static synthetic access$800(Lio/rong/imkit/manager/AudioRecordManager;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioRecordManager;->audioDBChanged()V

    return-void
.end method

.method static synthetic access$900(Lio/rong/imkit/manager/AudioRecordManager;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/manager/AudioRecordManager;->setCancelView()V

    return-void
.end method

.method private audioDBChanged()V
    .locals 2

    .line 592
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_0

    .line 593
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->getMaxAmplitude()I

    move-result v0

    div-int/lit16 v0, v0, 0x258

    .line 594
    div-int/lit8 v0, v0, 0x5

    packed-switch v0, :pswitch_data_0

    .line 617
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_ic_volume_8:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 614
    :pswitch_0
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_ic_volume_7:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 611
    :pswitch_1
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_ic_volume_6:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 608
    :pswitch_2
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_ic_volume_5:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 605
    :pswitch_3
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_ic_volume_4:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 602
    :pswitch_4
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_ic_volume_3:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 599
    :pswitch_5
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_ic_volume_2:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 596
    :pswitch_6
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_ic_volume_1:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private checkAudioTimeLength()Z
    .locals 5

    .line 535
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lio/rong/imkit/manager/AudioRecordManager;->smStartRecTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private deleteAudioFile()V
    .locals 2

    const-string v0, "AudioRecordManager"

    const-string v1, "deleteAudioFile"

    .line 554
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioPath:Landroid/net/Uri;

    if-eqz v0, :cond_0

    .line 557
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 558
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_0
    return-void
.end method

.method private destroyView()V
    .locals 2

    const-string v0, "AudioRecordManager"

    const-string v1, "destroyView"

    .line 417
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 419
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 420
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 421
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 422
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    const/4 v0, 0x0

    .line 423
    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    .line 424
    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    .line 425
    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    .line 426
    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mTimerTV:Landroid/widget/TextView;

    .line 427
    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mHandler:Landroid/os/Handler;

    .line 428
    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mContext:Landroid/content/Context;

    .line 429
    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRootView:Landroid/view/View;

    :cond_0
    return-void
.end method

.method public static getInstance()Lio/rong/imkit/manager/AudioRecordManager;
    .locals 1

    .line 66
    sget-object v0, Lio/rong/imkit/manager/AudioRecordManager$SingletonHolder;->sInstance:Lio/rong/imkit/manager/AudioRecordManager;

    return-object v0
.end method

.method private initView(Landroid/view/View;)V
    .locals 3

    .line 352
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mHandler:Landroid/os/Handler;

    .line 354
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 355
    sget v1, Lio/rong/imkit/R$layout;->rc_wi_vo_popup:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 357
    sget v1, Lio/rong/imkit/R$id;->rc_audio_state_image:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    .line 358
    sget v1, Lio/rong/imkit/R$id;->rc_audio_state_text:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    .line 359
    sget v1, Lio/rong/imkit/R$id;->rc_audio_timer:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mTimerTV:Landroid/widget/TextView;

    .line 361
    new-instance v1, Landroid/widget/PopupWindow;

    const/4 v2, -0x1

    invoke-direct {v1, v0, v2, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    iput-object v1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    .line 362
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    const/4 v1, 0x0

    const/16 v2, 0x11

    invoke-virtual {v0, p1, v2, v1, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 363
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 364
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 365
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    return-void
.end method

.method private muteAudioFocus(Landroid/media/AudioManager;Z)V
    .locals 2

    .line 624
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    const-string p1, "AudioRecordManager"

    const-string p2, "muteAudioFocus Android 2.1 and below can not stop music"

    .line 626
    invoke-static {p1, p2}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 630
    iget-object p2, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAfChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v0, 0x3

    const/4 v1, 0x2

    invoke-virtual {p1, p2, v0, v1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    goto :goto_0

    .line 632
    :cond_1
    iget-object p2, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAfChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {p1, p2}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    const/4 p1, 0x0

    .line 633
    iput-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAfChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    :goto_0
    return-void
.end method

.method private sendAudioFile()V
    .locals 6

    .line 563
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendAudioFile path = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioPath:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRecordManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioPath:Landroid/net/Uri;

    if-eqz v0, :cond_3

    .line 565
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 566
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    goto :goto_0

    .line 570
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lio/rong/imkit/manager/AudioRecordManager;->smStartRecTime:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    div-int/lit16 v1, v1, 0x3e8

    .line 571
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioPath:Landroid/net/Uri;

    iget v2, p0, Lio/rong/imkit/manager/AudioRecordManager;->RECORD_INTERVAL:I

    if-le v1, v2, :cond_1

    move v1, v2

    :cond_1
    invoke-static {v0, v1}, Lio/rong/message/VoiceMessage;->obtain(Landroid/net/Uri;I)Lio/rong/message/VoiceMessage;

    move-result-object v0

    .line 572
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/manager/AudioRecordManager;->mTargetId:Ljava/lang/String;

    iget-object v3, p0, Lio/rong/imkit/manager/AudioRecordManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v2, v3, v0}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v0

    new-instance v2, Lio/rong/imkit/manager/AudioRecordManager$3;

    invoke-direct {v2, p0}, Lio/rong/imkit/manager/AudioRecordManager$3;-><init>(Lio/rong/imkit/manager/AudioRecordManager;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v3, v2}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_1

    :cond_2
    :goto_0
    const-string v0, "sendAudioFile fail cause of file length 0 or audio permission denied"

    .line 567
    invoke-static {v1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method

.method private setCancelView()V
    .locals 3

    const-string v0, "AudioRecordManager"

    const-string v1, "setCancelView"

    .line 404
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 407
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mTimerTV:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 408
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 409
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v2, Lio/rong/imkit/R$drawable;->rc_ic_volume_cancel:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 410
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 411
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    sget v1, Lio/rong/imkit/R$string;->rc_voice_cancel:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 412
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    sget v1, Lio/rong/imkit/R$drawable;->rc_corner_voice_style:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method private setRecordingView()V
    .locals 3

    const-string v0, "AudioRecordManager"

    const-string v1, "setRecordingView"

    .line 391
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 394
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 395
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v2, Lio/rong/imkit/R$drawable;->rc_ic_volume_1:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 396
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 397
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    sget v1, Lio/rong/imkit/R$string;->rc_voice_rec:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 398
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 399
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mTimerTV:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private setTimeoutView(I)V
    .locals 4

    const/16 v0, 0x8

    const v1, 0x106000d

    const/4 v2, 0x0

    if-lez p1, :cond_0

    .line 370
    iget-object v3, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    if-eqz v3, :cond_1

    .line 371
    iget-object v3, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 372
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 373
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    sget v3, Lio/rong/imkit/R$string;->rc_voice_rec:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    .line 374
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 375
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mTimerTV:Landroid/widget/TextView;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v2

    const-string p1, "%s"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mTimerTV:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 379
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRecordWindow:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_1

    .line 380
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 381
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateIV:Landroid/widget/ImageView;

    sget v2, Lio/rong/imkit/R$drawable;->rc_ic_volume_wraning:I

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 382
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    sget v2, Lio/rong/imkit/R$string;->rc_voice_too_long:I

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 383
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mStateTV:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 384
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mTimerTV:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private startRec()V
    .locals 5

    const-string v0, "AudioRecordManager"

    const-string v1, "startRec"

    .line 502
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    :try_start_0
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lio/rong/imkit/manager/AudioRecordManager;->muteAudioFocus(Landroid/media/AudioManager;Z)V

    .line 506
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioManager:Landroid/media/AudioManager;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->setMode(I)V

    .line 507
    new-instance v0, Landroid/media/MediaRecorder;

    invoke-direct {v0}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 509
    :try_start_1
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "rc_audio_encoding_bit_rate"

    const-string v3, "integer"

    .line 510
    iget-object v4, p0, Lio/rong/imkit/manager/AudioRecordManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 511
    iget-object v2, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    const/16 v3, 0x1f40

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    .line 512
    iget-object v2, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2, v0}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V
    :try_end_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 514
    :try_start_2
    invoke-virtual {v0}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    .line 516
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    .line 517
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 518
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    .line 519
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    .line 520
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "temp.voice"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioPath:Landroid/net/Uri;

    .line 521
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioPath:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    .line 522
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V

    .line 523
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->start()V

    .line 525
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x7

    .line 526
    iput v1, v0, Landroid/os/Message;->what:I

    const/16 v1, 0xa

    .line 527
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 528
    iget-object v1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mHandler:Landroid/os/Handler;

    iget v2, p0, Lio/rong/imkit/manager/AudioRecordManager;->RECORD_INTERVAL:I

    mul-int/lit16 v2, v2, 0x3e8

    add-int/lit16 v2, v2, -0x2710

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 530
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private stopRec()V
    .locals 2

    const-string v0, "AudioRecordManager"

    const-string v1, "stopRec"

    .line 540
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    :try_start_0
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lio/rong/imkit/manager/AudioRecordManager;->muteAudioFocus(Landroid/media/AudioManager;Z)V

    .line 543
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_0

    .line 544
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V

    .line 545
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V

    const/4 v0, 0x0

    .line 546
    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mMediaRecorder:Landroid/media/MediaRecorder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 549
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public continueRecord()V
    .locals 1

    const/4 v0, 0x4

    .line 476
    invoke-virtual {p0, v0}, Lio/rong/imkit/manager/AudioRecordManager;->sendEmptyMessage(I)V

    return-void
.end method

.method public destroyRecord()V
    .locals 2

    .line 485
    new-instance v0, Lio/rong/imkit/manager/AudioStateMessage;

    invoke-direct {v0}, Lio/rong/imkit/manager/AudioStateMessage;-><init>()V

    const/4 v1, 0x1

    .line 486
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lio/rong/imkit/manager/AudioStateMessage;->obj:Ljava/lang/Object;

    const/4 v1, 0x5

    .line 487
    iput v1, v0, Lio/rong/imkit/manager/AudioStateMessage;->what:I

    .line 488
    invoke-virtual {p0, v0}, Lio/rong/imkit/manager/AudioRecordManager;->sendMessage(Lio/rong/imkit/manager/AudioStateMessage;)V

    return-void
.end method

.method public getMaxVoiceDuration()I
    .locals 1

    .line 438
    iget v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->RECORD_INTERVAL:I

    return v0
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 3

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRecordManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 331
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    const/16 v2, 0x8

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 339
    :cond_0
    invoke-static {}, Lio/rong/imkit/manager/AudioStateMessage;->obtain()Lio/rong/imkit/manager/AudioStateMessage;

    move-result-object v0

    .line 340
    iput v1, v0, Lio/rong/imkit/manager/AudioStateMessage;->what:I

    .line 341
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput-object p1, v0, Lio/rong/imkit/manager/AudioStateMessage;->obj:Ljava/lang/Object;

    .line 342
    invoke-virtual {p0, v0}, Lio/rong/imkit/manager/AudioRecordManager;->sendMessage(Lio/rong/imkit/manager/AudioStateMessage;)V

    goto :goto_0

    .line 333
    :cond_1
    invoke-static {}, Lio/rong/imkit/manager/AudioStateMessage;->obtain()Lio/rong/imkit/manager/AudioStateMessage;

    move-result-object v0

    .line 334
    iget v1, p1, Landroid/os/Message;->what:I

    iput v1, v0, Lio/rong/imkit/manager/AudioStateMessage;->what:I

    .line 335
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput-object p1, v0, Lio/rong/imkit/manager/AudioStateMessage;->obj:Ljava/lang/Object;

    .line 336
    invoke-virtual {p0, v0}, Lio/rong/imkit/manager/AudioRecordManager;->sendMessage(Lio/rong/imkit/manager/AudioStateMessage;)V

    goto :goto_0

    .line 345
    :cond_2
    invoke-virtual {p0, v1}, Lio/rong/imkit/manager/AudioRecordManager;->sendEmptyMessage(I)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method sendEmptyMessage(I)V
    .locals 1

    .line 496
    invoke-static {}, Lio/rong/imkit/manager/AudioStateMessage;->obtain()Lio/rong/imkit/manager/AudioStateMessage;

    move-result-object v0

    .line 497
    iput p1, v0, Lio/rong/imkit/manager/AudioStateMessage;->what:I

    .line 498
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mCurAudioState:Lio/rong/imkit/manager/IAudioState;

    invoke-virtual {p1, v0}, Lio/rong/imkit/manager/IAudioState;->handleMessage(Lio/rong/imkit/manager/AudioStateMessage;)V

    return-void
.end method

.method sendMessage(Lio/rong/imkit/manager/AudioStateMessage;)V
    .locals 1

    .line 492
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mCurAudioState:Lio/rong/imkit/manager/IAudioState;

    invoke-virtual {v0, p1}, Lio/rong/imkit/manager/IAudioState;->handleMessage(Lio/rong/imkit/manager/AudioStateMessage;)V

    return-void
.end method

.method public setMaxVoiceDuration(I)V
    .locals 0

    .line 434
    iput p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->RECORD_INTERVAL:I

    return-void
.end method

.method public startRecord(Landroid/view/View;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 2

    .line 442
    iput-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mRootView:Landroid/view/View;

    .line 443
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mContext:Landroid/content/Context;

    .line 444
    iput-object p2, p0, Lio/rong/imkit/manager/AudioRecordManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 445
    iput-object p3, p0, Lio/rong/imkit/manager/AudioRecordManager;->mTargetId:Ljava/lang/String;

    .line 446
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioManager:Landroid/media/AudioManager;

    if-nez p1, :cond_0

    return-void

    .line 450
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAfChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    if-eqz p1, :cond_1

    .line 451
    iget-object v0, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    const/4 p1, 0x0

    .line 452
    iput-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAfChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 454
    :cond_1
    new-instance p1, Lio/rong/imkit/manager/AudioRecordManager$2;

    invoke-direct {p1, p0}, Lio/rong/imkit/manager/AudioRecordManager$2;-><init>(Lio/rong/imkit/manager/AudioRecordManager;)V

    iput-object p1, p0, Lio/rong/imkit/manager/AudioRecordManager;->mAfChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 p1, 0x1

    .line 464
    invoke-virtual {p0, p1}, Lio/rong/imkit/manager/AudioRecordManager;->sendEmptyMessage(I)V

    .line 466
    invoke-static {}, Lio/rong/imlib/TypingMessage/TypingMessageManager;->getInstance()Lio/rong/imlib/TypingMessage/TypingMessageManager;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/TypingMessage/TypingMessageManager;->isShowMessageTyping()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 467
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    const-string v0, "RC:VcMsg"

    invoke-virtual {p1, p2, p3, v0}, Lio/rong/imlib/RongIMClient;->sendTypingStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public stopRecord()V
    .locals 1

    const/4 v0, 0x5

    .line 480
    invoke-virtual {p0, v0}, Lio/rong/imkit/manager/AudioRecordManager;->sendEmptyMessage(I)V

    return-void
.end method

.method public willCancelRecord()V
    .locals 1

    const/4 v0, 0x3

    .line 472
    invoke-virtual {p0, v0}, Lio/rong/imkit/manager/AudioRecordManager;->sendEmptyMessage(I)V

    return-void
.end method
