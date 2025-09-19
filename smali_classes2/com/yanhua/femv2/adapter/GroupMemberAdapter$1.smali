.class Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;
.super Ljava/lang/Object;
.source "GroupMemberAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

.field final synthetic val$friendInfo:Lcom/yanhua/femv2/model/tech/UserInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/adapter/GroupMemberAdapter;Lcom/yanhua/femv2/model/tech/UserInfo;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;->val$friendInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 108
    check-cast p1, Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 109
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

    invoke-static {p1}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->access$100(Lcom/yanhua/femv2/adapter/GroupMemberAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;->val$friendInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 111
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

    invoke-static {p1}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->access$100(Lcom/yanhua/femv2/adapter/GroupMemberAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;->val$friendInfo:Lcom/yanhua/femv2/model/tech/UserInfo;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method
