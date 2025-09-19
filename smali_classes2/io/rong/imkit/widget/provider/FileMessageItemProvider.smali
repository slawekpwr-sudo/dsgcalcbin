.class public Lio/rong/imkit/widget/provider/FileMessageItemProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "FileMessageItemProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider<",
        "Lio/rong/message/FileMessage;",
        ">;"
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    messageContent = Lio/rong/message/FileMessage;
    showProgress = false
    showReadState = true
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FileMessageItemProvider"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 29
    check-cast p3, Lio/rong/message/FileMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/FileMessageItemProvider;->bindView(Landroid/view/View;ILio/rong/message/FileMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILio/rong/message/FileMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 2

    .line 76
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;

    .line 78
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object p2

    sget-object v0, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne p2, v0, :cond_0

    .line 79
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->message:Landroid/widget/LinearLayout;

    sget v0, Lio/rong/imkit/R$drawable;->rc_ic_bubble_right_file:I

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_0

    .line 81
    :cond_0
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->message:Landroid/widget/LinearLayout;

    sget v0, Lio/rong/imkit/R$drawable;->rc_ic_bubble_left_file:I

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 83
    :goto_0
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->fileName:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/message/FileMessage;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    invoke-virtual {p3}, Lio/rong/message/FileMessage;->getSize()J

    move-result-wide v0

    .line 85
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->fileSize:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->fileTypeImage:Landroid/widget/ImageView;

    invoke-virtual {p3}, Lio/rong/message/FileMessage;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lio/rong/imkit/utils/FileTypeUtils;->fileTypeImageId(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 88
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object p2

    sget-object p3, Lio/rong/imlib/model/Message$SentStatus;->SENDING:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {p2, p3}, Lio/rong/imlib/model/Message$SentStatus;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 p3, 0x0

    const/4 v0, 0x4

    if-eqz p2, :cond_1

    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getProgress()I

    move-result p2

    const/16 v1, 0x64

    if-ge p2, v1, :cond_1

    .line 89
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->fileUploadProgress:Landroid/widget/ProgressBar;

    invoke-virtual {p2, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 90
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->cancelButton:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 91
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->canceledMessage:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 92
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->fileUploadProgress:Landroid/widget/ProgressBar;

    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getProgress()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/ProgressBar;->setProgress(I)V

    goto :goto_2

    .line 94
    :cond_1
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object p2

    sget-object v1, Lio/rong/imlib/model/Message$SentStatus;->CANCELED:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {p2, v1}, Lio/rong/imlib/model/Message$SentStatus;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 95
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->canceledMessage:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 97
    :cond_2
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->canceledMessage:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 99
    :goto_1
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->fileUploadProgress:Landroid/widget/ProgressBar;

    invoke-virtual {p2, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 100
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->cancelButton:Landroid/widget/RelativeLayout;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 103
    :goto_2
    iget-object p2, p1, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->cancelButton:Landroid/widget/RelativeLayout;

    new-instance p3, Lio/rong/imkit/widget/provider/FileMessageItemProvider$1;

    invoke-direct {p3, p0, p4, p1}, Lio/rong/imkit/widget/provider/FileMessageItemProvider$1;-><init>(Lio/rong/imkit/widget/provider/FileMessageItemProvider;Lio/rong/imkit/model/UIMessage;Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;)V

    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic getContentSummary(Landroid/content/Context;Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 29
    check-cast p2, Lio/rong/message/FileMessage;

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/provider/FileMessageItemProvider;->getContentSummary(Landroid/content/Context;Lio/rong/message/FileMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Landroid/content/Context;Lio/rong/message/FileMessage;)Landroid/text/Spannable;
    .locals 2

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 143
    invoke-virtual {p2}, Lio/rong/message/FileMessage;->getName()Ljava/lang/String;

    move-result-object p2

    .line 144
    sget v1, Lio/rong/imkit/R$string;->rc_message_content_file:I

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    .line 145
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    new-instance p1, Landroid/text/SpannableString;

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method public bridge synthetic getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 29
    check-cast p1, Lio/rong/message/FileMessage;

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/provider/FileMessageItemProvider;->getContentSummary(Lio/rong/message/FileMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Lio/rong/message/FileMessage;)Landroid/text/Spannable;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 52
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lio/rong/imkit/R$layout;->rc_item_file_message:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 53
    new-instance p2, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;

    invoke-direct {p2, v0}, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;-><init>(Lio/rong/imkit/widget/provider/FileMessageItemProvider$1;)V

    .line 54
    sget v0, Lio/rong/imkit/R$id;->rc_message:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->message:Landroid/widget/LinearLayout;

    .line 55
    sget v0, Lio/rong/imkit/R$id;->rc_msg_iv_file_type_image:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->fileTypeImage:Landroid/widget/ImageView;

    .line 56
    sget v0, Lio/rong/imkit/R$id;->rc_msg_tv_file_name:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->fileName:Landroid/widget/TextView;

    .line 57
    sget v0, Lio/rong/imkit/R$id;->rc_msg_tv_file_size:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->fileSize:Landroid/widget/TextView;

    .line 58
    sget v0, Lio/rong/imkit/R$id;->rc_msg_pb_file_upload_progress:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->fileUploadProgress:Landroid/widget/ProgressBar;

    .line 59
    sget v0, Lio/rong/imkit/R$id;->rc_btn_cancel:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->cancelButton:Landroid/widget/RelativeLayout;

    .line 60
    sget v0, Lio/rong/imkit/R$id;->rc_msg_canceled:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/FileMessageItemProvider$ViewHolder;->canceledMessage:Landroid/widget/TextView;

    .line 61
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public bridge synthetic onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 29
    check-cast p3, Lio/rong/message/FileMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/FileMessageItemProvider;->onItemClick(Landroid/view/View;ILio/rong/message/FileMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/message/FileMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 1

    .line 160
    new-instance p2, Landroid/content/Intent;

    const-string v0, "io.rong.imkit.intent.action.openfile"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 161
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "FileMessage"

    .line 162
    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 163
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p3

    const-string v0, "Message"

    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 164
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getProgress()I

    move-result p3

    const-string p4, "Progress"

    invoke-virtual {p2, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 165
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
