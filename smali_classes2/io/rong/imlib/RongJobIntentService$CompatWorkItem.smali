.class final Lio/rong/imlib/RongJobIntentService$CompatWorkItem;
.super Ljava/lang/Object;
.source "RongJobIntentService.java"

# interfaces
.implements Lio/rong/imlib/RongJobIntentService$GenericWorkItem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongJobIntentService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "CompatWorkItem"
.end annotation


# instance fields
.field final mIntent:Landroid/content/Intent;

.field final mStartId:I

.field final synthetic this$0:Lio/rong/imlib/RongJobIntentService;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongJobIntentService;Landroid/content/Intent;I)V
    .locals 0

    .line 361
    iput-object p1, p0, Lio/rong/imlib/RongJobIntentService$CompatWorkItem;->this$0:Lio/rong/imlib/RongJobIntentService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 362
    iput-object p2, p0, Lio/rong/imlib/RongJobIntentService$CompatWorkItem;->mIntent:Landroid/content/Intent;

    .line 363
    iput p3, p0, Lio/rong/imlib/RongJobIntentService$CompatWorkItem;->mStartId:I

    return-void
.end method


# virtual methods
.method public complete()V
    .locals 2

    .line 374
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService$CompatWorkItem;->this$0:Lio/rong/imlib/RongJobIntentService;

    iget v1, p0, Lio/rong/imlib/RongJobIntentService$CompatWorkItem;->mStartId:I

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongJobIntentService;->stopSelf(I)V

    return-void
.end method

.method public getIntent()Landroid/content/Intent;
    .locals 1

    .line 368
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService$CompatWorkItem;->mIntent:Landroid/content/Intent;

    return-object v0
.end method
