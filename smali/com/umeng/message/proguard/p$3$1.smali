.class Lcom/umeng/message/proguard/p$3$1;
.super Lcom/taobao/agoo/IRegister;
.source "UPushImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/p$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/message/proguard/p$3;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/p$3;)V
    .locals 0

    .line 456
    iput-object p1, p0, Lcom/umeng/message/proguard/p$3$1;->a:Lcom/umeng/message/proguard/p$3;

    invoke-direct {p0}, Lcom/taobao/agoo/IRegister;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 465
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "register failed! code:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", desc:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, ""

    invoke-static {v1, v0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 466
    iget-object v0, p0, Lcom/umeng/message/proguard/p$3$1;->a:Lcom/umeng/message/proguard/p$3;

    iget-object v0, v0, Lcom/umeng/message/proguard/p$3;->d:Lcom/umeng/message/proguard/p;

    invoke-static {v0, p1, p2}, Lcom/umeng/message/proguard/p;->a(Lcom/umeng/message/proguard/p;Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    sget-object p1, Lcom/umeng/message/proguard/t;->a:Ljava/lang/String;

    const-string p2, "\\|"

    invoke-static {p1, v2, p2}, Lcom/umeng/commonsdk/debug/UMLog;->aq(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 459
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "register success. deviceToken:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, ""

    invoke-static {v1, v0}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 460
    iget-object v0, p0, Lcom/umeng/message/proguard/p$3$1;->a:Lcom/umeng/message/proguard/p$3;

    iget-object v0, v0, Lcom/umeng/message/proguard/p$3;->d:Lcom/umeng/message/proguard/p;

    invoke-static {v0, p1}, Lcom/umeng/message/proguard/p;->a(Lcom/umeng/message/proguard/p;Ljava/lang/String;)V

    return-void
.end method
