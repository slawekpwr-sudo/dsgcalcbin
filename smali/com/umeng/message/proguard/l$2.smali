.class final Lcom/umeng/message/proguard/l$2;
.super Ljava/lang/Object;
.source "Helper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/l;->d(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 888
    iput-object p1, p0, Lcom/umeng/message/proguard/l$2;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 891
    iget-object v0, p0, Lcom/umeng/message/proguard/l$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getRegisterTimes()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "pushAgent.register\u65b9\u6cd5\u5e94\u8be5\u5728\u4e3b\u8fdb\u7a0b\u548cchannel\u8fdb\u7a0b\u4e2d\u90fd\u88ab\u8c03\u7528!"

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const-string v4, "Helper"

    .line 893
    invoke-static {v4, v0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 894
    sget-object v0, Lcom/umeng/message/proguard/t;->b:Ljava/lang/String;

    const-string v4, "\\|"

    invoke-static {v0, v3, v4}, Lcom/umeng/commonsdk/debug/UMLog;->aq(Ljava/lang/String;ILjava/lang/String;)V

    .line 895
    iget-object v0, p0, Lcom/umeng/message/proguard/l$2;->a:Landroid/content/Context;

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    :goto_0
    const/4 v1, 0x3

    if-ge v3, v1, :cond_0

    .line 898
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/umeng/message/proguard/l$2$1;

    invoke-direct {v2, p0, v0}, Lcom/umeng/message/proguard/l$2$1;-><init>(Lcom/umeng/message/proguard/l$2;Landroid/widget/Toast;)V

    mul-int/lit16 v4, v3, 0xdac

    int-to-long v4, v4

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
