.class Lcom/umeng/message/proguard/s$a;
.super Ljava/lang/Object;
.source "UPushTrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/proguard/s;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/umeng/message/proguard/s;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 52
    new-instance v0, Lcom/umeng/message/proguard/s;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/umeng/message/proguard/s;-><init>(Lcom/umeng/message/proguard/s$1;)V

    sput-object v0, Lcom/umeng/message/proguard/s$a;->a:Lcom/umeng/message/proguard/s;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/umeng/message/proguard/s;
    .locals 1

    .line 51
    sget-object v0, Lcom/umeng/message/proguard/s$a;->a:Lcom/umeng/message/proguard/s;

    return-object v0
.end method
