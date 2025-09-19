.class Lcom/umeng/message/proguard/p$a;
.super Ljava/lang/Object;
.source "UPushImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/proguard/p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/umeng/message/proguard/p;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 590
    new-instance v0, Lcom/umeng/message/proguard/p;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/umeng/message/proguard/p;-><init>(Lcom/umeng/message/proguard/p$1;)V

    sput-object v0, Lcom/umeng/message/proguard/p$a;->a:Lcom/umeng/message/proguard/p;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 589
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/umeng/message/proguard/p;
    .locals 1

    .line 589
    sget-object v0, Lcom/umeng/message/proguard/p$a;->a:Lcom/umeng/message/proguard/p;

    return-object v0
.end method
