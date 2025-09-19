.class Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;
.super Ljava/lang/Object;
.source "UpdataServerListAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

.field final synthetic val$currentService:Lcom/yanhua/femv2/model/tech/TechInfo$Service;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;Lcom/yanhua/femv2/model/tech/TechInfo$Service;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;->val$currentService:Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 77
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->selectedIds:Ljava/util/List;

    iget-object p2, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;->val$currentService:Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 78
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->selectedIds:Ljava/util/List;

    iget-object p2, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;->val$currentService:Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 81
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->selectedIds:Ljava/util/List;

    iget-object p2, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;->val$currentService:Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 82
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->selectedIds:Ljava/util/List;

    iget-object p2, p0, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter$1;->val$currentService:Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method
