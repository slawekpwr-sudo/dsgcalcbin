.class public Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;
.super Ljava/lang/Object;
.source "SoundPoolPlayUtil.java"


# static fields
.field private static mSoundPool:Landroid/media/SoundPool;

.field private static soundSrc:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .locals 1

    .line 15
    sget v0, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->soundSrc:I

    return v0
.end method

.method static synthetic access$100()Landroid/media/SoundPool;
    .locals 1

    .line 15
    sget-object v0, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->mSoundPool:Landroid/media/SoundPool;

    return-object v0
.end method

.method public static crop()Landroid/media/SoundPool;
    .locals 4

    .line 22
    sget-object v0, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->mSoundPool:Landroid/media/SoundPool;

    if-nez v0, :cond_1

    .line 23
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x3

    const/16 v3, 0xa

    if-lt v0, v1, :cond_0

    .line 24
    new-instance v0, Landroid/media/SoundPool$Builder;

    invoke-direct {v0}, Landroid/media/SoundPool$Builder;-><init>()V

    invoke-virtual {v0, v3}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object v0

    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 25
    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setLegacyStreamType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 24
    invoke-virtual {v0, v1}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    move-result-object v0

    .line 25
    invoke-virtual {v0}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->mSoundPool:Landroid/media/SoundPool;

    goto :goto_0

    .line 27
    :cond_0
    new-instance v0, Landroid/media/SoundPool;

    const/4 v1, 0x0

    invoke-direct {v0, v3, v2, v1}, Landroid/media/SoundPool;-><init>(III)V

    sput-object v0, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->mSoundPool:Landroid/media/SoundPool;

    .line 30
    :cond_1
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->mSoundPool:Landroid/media/SoundPool;

    return-object v0
.end method

.method public static playSound(II)V
    .locals 2

    .line 40
    sget-object v0, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_1

    .line 43
    new-instance v1, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil$1;

    invoke-direct {v1}, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/media/SoundPool;->setOnLoadCompleteListener(Landroid/media/SoundPool$OnLoadCompleteListener;)V

    const/4 v0, -0x1

    if-le p0, v0, :cond_0

    .line 52
    sget-object v0, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->mSoundPool:Landroid/media/SoundPool;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p0, p1}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result p0

    sput p0, Lcom/yanhua/femv2/utils/SoundPoolPlayUtil;->soundSrc:I

    :cond_0
    return-void

    .line 41
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "null Exception!"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
