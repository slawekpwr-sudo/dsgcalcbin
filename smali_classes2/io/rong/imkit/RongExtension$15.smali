.class Lio/rong/imkit/RongExtension$15;
.super Ljava/lang/Object;
.source "RongExtension.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongExtension;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/RongExtension;


# direct methods
.method constructor <init>(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 927
    iput-object p1, p0, Lio/rong/imkit/RongExtension$15;->this$0:Lio/rong/imkit/RongExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 930
    iget-object p1, p0, Lio/rong/imkit/RongExtension$15;->this$0:Lio/rong/imkit/RongExtension;

    const/16 v0, 0x8

    invoke-static {p1, v0}, Lio/rong/imkit/RongExtension;->access$000(Lio/rong/imkit/RongExtension;I)V

    .line 931
    iget-object p1, p0, Lio/rong/imkit/RongExtension$15;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$2100(Lio/rong/imkit/RongExtension;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lio/rong/imkit/RongExtension;->access$2200(Lio/rong/imkit/RongExtension;ILjava/util/List;)V

    return-void
.end method
