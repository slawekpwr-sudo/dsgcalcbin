.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;
.super Ljava/lang/Object;
.source "RongCloudWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RongMessage"
.end annotation


# instance fields
.field public message:Lio/rong/imlib/model/Message;

.field public messageId:I

.field public pushContent:Ljava/lang/String;

.field public pushData:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 354
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 355
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;->message:Lio/rong/imlib/model/Message;

    .line 356
    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;->pushContent:Ljava/lang/String;

    .line 357
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;->pushData:Ljava/lang/String;

    return-void
.end method
