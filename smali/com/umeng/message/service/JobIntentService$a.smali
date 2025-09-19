.class final Lcom/umeng/message/service/JobIntentService$a;
.super Landroid/os/AsyncTask;
.source "JobIntentService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/service/JobIntentService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lcom/umeng/message/service/JobIntentService;",
        "Ljava/lang/Void;",
        "Lcom/umeng/message/service/JobIntentService;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 234
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs a([Lcom/umeng/message/service/JobIntentService;)Lcom/umeng/message/service/JobIntentService;
    .locals 2

    if-eqz p1, :cond_2

    .line 239
    array-length v0, p1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 242
    aget-object p1, p1, v0

    .line 245
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Lcom/umeng/message/service/JobIntentService;->c()Lcom/umeng/message/service/JobIntentService$GenericWorkItem;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 246
    invoke-interface {v0}, Lcom/umeng/message/service/JobIntentService$GenericWorkItem;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/umeng/message/service/JobIntentService;->a(Landroid/content/Intent;)V

    .line 247
    invoke-interface {v0}, Lcom/umeng/message/service/JobIntentService$GenericWorkItem;->complete()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_1
    return-object p1

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected a(Lcom/umeng/message/service/JobIntentService;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 258
    :try_start_0
    invoke-virtual {p1}, Lcom/umeng/message/service/JobIntentService;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method protected b(Lcom/umeng/message/service/JobIntentService;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 268
    :try_start_0
    invoke-virtual {p1}, Lcom/umeng/message/service/JobIntentService;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 231
    check-cast p1, [Lcom/umeng/message/service/JobIntentService;

    invoke-virtual {p0, p1}, Lcom/umeng/message/service/JobIntentService$a;->a([Lcom/umeng/message/service/JobIntentService;)Lcom/umeng/message/service/JobIntentService;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic onCancelled(Ljava/lang/Object;)V
    .locals 0

    .line 231
    check-cast p1, Lcom/umeng/message/service/JobIntentService;

    invoke-virtual {p0, p1}, Lcom/umeng/message/service/JobIntentService$a;->a(Lcom/umeng/message/service/JobIntentService;)V

    return-void
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 231
    check-cast p1, Lcom/umeng/message/service/JobIntentService;

    invoke-virtual {p0, p1}, Lcom/umeng/message/service/JobIntentService$a;->b(Lcom/umeng/message/service/JobIntentService;)V

    return-void
.end method
