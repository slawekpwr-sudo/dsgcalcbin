.class public Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;
.super Ljava/lang/Object;
.source "PrivateConversationProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/widget/provider/PrivateConversationProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ViewHolder"
.end annotation


# instance fields
.field public content:Landroid/widget/TextView;

.field public notificationBlockImage:Landroid/widget/ImageView;

.field public readStatus:Landroid/widget/ImageView;

.field final synthetic this$0:Lio/rong/imkit/widget/provider/PrivateConversationProvider;

.field public time:Landroid/widget/TextView;

.field public title:Landroid/widget/TextView;


# direct methods
.method protected constructor <init>(Lio/rong/imkit/widget/provider/PrivateConversationProvider;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;->this$0:Lio/rong/imkit/widget/provider/PrivateConversationProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
