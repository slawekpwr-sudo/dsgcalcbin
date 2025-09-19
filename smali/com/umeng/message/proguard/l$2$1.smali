.class Lcom/umeng/message/proguard/l$2$1;
.super Ljava/lang/Object;
.source "Helper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/l$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/widget/Toast;

.field final synthetic b:Lcom/umeng/message/proguard/l$2;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/l$2;Landroid/widget/Toast;)V
    .locals 0

    .line 898
    iput-object p1, p0, Lcom/umeng/message/proguard/l$2$1;->b:Lcom/umeng/message/proguard/l$2;

    iput-object p2, p0, Lcom/umeng/message/proguard/l$2$1;->a:Landroid/widget/Toast;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 902
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/proguard/l$2$1;->a:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
