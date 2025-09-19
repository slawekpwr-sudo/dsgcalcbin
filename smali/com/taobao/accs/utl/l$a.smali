.class public Lcom/taobao/accs/utl/l$a;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/accs/utl/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:J


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 215
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 216
    iput-object p1, p0, Lcom/taobao/accs/utl/l$a;->a:Ljava/lang/String;

    .line 217
    iput p2, p0, Lcom/taobao/accs/utl/l$a;->b:I

    .line 218
    invoke-static {}, Lcom/taobao/accs/utl/l;->d()Landroid/app/Application;

    move-result-object p1

    invoke-static {p1}, Lcom/taobao/accs/utl/u;->b(Landroid/content/Context;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/taobao/accs/utl/l$a;->c:J

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 224
    invoke-static {}, Lcom/taobao/accs/utl/l;->f()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const-string v5, "lastActiveTime"

    aput-object v5, v3, v4

    iget-wide v4, p0, Lcom/taobao/accs/utl/l$a;->c:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const/4 v4, 0x2

    const-string v5, "currentActiveTime"

    aput-object v5, v3, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v3, v5

    const-string v4, "click report"

    invoke-static {v2, v4, v3}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 225
    iget-wide v2, p0, Lcom/taobao/accs/utl/l$a;->c:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_0

    invoke-static {v2, v3, v0, v1}, Lcom/taobao/accs/utl/UtilityImpl;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 226
    :cond_0
    iget v0, p0, Lcom/taobao/accs/utl/l$a;->b:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/taobao/accs/utl/l$a;->b:I

    .line 228
    :cond_1
    invoke-static {}, Lcom/taobao/accs/utl/l;->d()Landroid/app/Application;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/accs/utl/l$a;->a:Ljava/lang/String;

    const/4 v3, 0x0

    iget v4, p0, Lcom/taobao/accs/utl/l$a;->b:I

    iget-wide v5, p0, Lcom/taobao/accs/utl/l$a;->c:J

    invoke-static/range {v1 .. v6}, Lcom/taobao/agoo/TaobaoRegister;->clickMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJ)V

    return-void
.end method
