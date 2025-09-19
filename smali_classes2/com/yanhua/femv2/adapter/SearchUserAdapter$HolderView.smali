.class Lcom/yanhua/femv2/adapter/SearchUserAdapter$HolderView;
.super Ljava/lang/Object;
.source "SearchUserAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/SearchUserAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "HolderView"
.end annotation


# instance fields
.field avatarView:Landroid/widget/ImageView;

.field nickNameView:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/yanhua/femv2/adapter/SearchUserAdapter;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/adapter/SearchUserAdapter;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter$HolderView;->this$0:Lcom/yanhua/femv2/adapter/SearchUserAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
