.class public Lcom/yanhua/femv2/utils/ToastUtil;
.super Ljava/lang/Object;
.source "ToastUtil.java"


# static fields
.field public static final SHOWTIME:I = 0x1f40

.field private static mHandler:Landroid/os/Handler;

.field private static mToast:Landroid/widget/Toast;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 13
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/yanhua/femv2/utils/ToastUtil;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/widget/Toast;
    .locals 1

    .line 11
    sget-object v0, Lcom/yanhua/femv2/utils/ToastUtil;->mToast:Landroid/widget/Toast;

    return-object v0
.end method

.method static synthetic access$002(Landroid/widget/Toast;)Landroid/widget/Toast;
    .locals 0

    .line 11
    sput-object p0, Lcom/yanhua/femv2/utils/ToastUtil;->mToast:Landroid/widget/Toast;

    return-object p0
.end method

.method public static showLongMessage(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 31
    sget-object v0, Lcom/yanhua/femv2/utils/ToastUtil;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/utils/ToastUtil$2;

    invoke-direct {v1, p1, p0}, Lcom/yanhua/femv2/utils/ToastUtil$2;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static showTipMessage(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 17
    sget-object v0, Lcom/yanhua/femv2/utils/ToastUtil;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/utils/ToastUtil$1;

    invoke-direct {v1, p1, p0}, Lcom/yanhua/femv2/utils/ToastUtil$1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static showTipMessage(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 2

    .line 46
    sget-object v0, Lcom/yanhua/femv2/utils/ToastUtil;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/utils/ToastUtil$3;

    invoke-direct {v1, p1, p0, p2}, Lcom/yanhua/femv2/utils/ToastUtil$3;-><init>(Ljava/lang/String;Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
