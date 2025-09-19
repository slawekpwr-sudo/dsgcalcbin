.class final Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;
.super Ljava/lang/Object;
.source "RongContactListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/RongContactListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Holder"
.end annotation


# instance fields
.field accountView:Landroid/widget/TextView;

.field avatarIconView:Landroid/widget/ImageView;

.field countView:Landroid/widget/TextView;

.field detailIconView:Landroid/widget/ImageView;

.field nameView:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/yanhua/femv2/adapter/RongContactListAdapter;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/adapter/RongContactListAdapter;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/RongContactListAdapter$Holder;->this$0:Lcom/yanhua/femv2/adapter/RongContactListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
