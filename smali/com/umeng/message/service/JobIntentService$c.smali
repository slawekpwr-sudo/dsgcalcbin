.class final Lcom/umeng/message/service/JobIntentService$c;
.super Ljava/lang/Object;
.source "JobIntentService.java"

# interfaces
.implements Lcom/umeng/message/service/JobIntentService$GenericWorkItem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/service/JobIntentService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "c"
.end annotation


# instance fields
.field final a:Landroid/content/Intent;

.field final b:I

.field final synthetic c:Lcom/umeng/message/service/JobIntentService;


# direct methods
.method constructor <init>(Lcom/umeng/message/service/JobIntentService;Landroid/content/Intent;I)V
    .locals 0

    .line 279
    iput-object p1, p0, Lcom/umeng/message/service/JobIntentService$c;->c:Lcom/umeng/message/service/JobIntentService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 280
    iput-object p2, p0, Lcom/umeng/message/service/JobIntentService$c;->a:Landroid/content/Intent;

    .line 281
    iput p3, p0, Lcom/umeng/message/service/JobIntentService$c;->b:I

    return-void
.end method


# virtual methods
.method public complete()V
    .locals 2

    .line 290
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService$c;->c:Lcom/umeng/message/service/JobIntentService;

    iget v1, p0, Lcom/umeng/message/service/JobIntentService$c;->b:I

    invoke-virtual {v0, v1}, Lcom/umeng/message/service/JobIntentService;->stopSelf(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public getIntent()Landroid/content/Intent;
    .locals 1

    .line 285
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService$c;->a:Landroid/content/Intent;

    return-object v0
.end method
