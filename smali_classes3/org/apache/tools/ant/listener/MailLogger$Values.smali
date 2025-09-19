.class Lorg/apache/tools/ant/listener/MailLogger$Values;
.super Ljava/lang/Object;
.source "MailLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/listener/MailLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Values"
.end annotation


# instance fields
.field private from:Ljava/lang/String;

.field private mailhost:Ljava/lang/String;

.field private password:Ljava/lang/String;

.field private port:I

.field private replytoList:Ljava/lang/String;

.field private ssl:Z

.field private subject:Ljava/lang/String;

.field private toList:Ljava/lang/String;

.field private user:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/listener/MailLogger$1;)V
    .locals 0

    .line 152
    invoke-direct {p0}, Lorg/apache/tools/ant/listener/MailLogger$Values;-><init>()V

    return-void
.end method


# virtual methods
.method public from()Ljava/lang/String;
    .locals 1

    .line 195
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->from:Ljava/lang/String;

    return-object v0
.end method

.method public from(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .locals 0

    .line 198
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->from:Ljava/lang/String;

    return-object p0
.end method

.method public mailhost()Ljava/lang/String;
    .locals 1

    .line 155
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->mailhost:Ljava/lang/String;

    return-object v0
.end method

.method public mailhost(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .locals 0

    .line 158
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->mailhost:Ljava/lang/String;

    return-object p0
.end method

.method public password()Ljava/lang/String;
    .locals 1

    .line 179
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->password:Ljava/lang/String;

    return-object v0
.end method

.method public password(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .locals 0

    .line 182
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->password:Ljava/lang/String;

    return-object p0
.end method

.method public port()I
    .locals 1

    .line 163
    iget v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->port:I

    return v0
.end method

.method public port(I)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .locals 0

    .line 166
    iput p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->port:I

    return-object p0
.end method

.method public replytoList()Ljava/lang/String;
    .locals 1

    .line 203
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->replytoList:Ljava/lang/String;

    return-object v0
.end method

.method public replytoList(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .locals 0

    .line 206
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->replytoList:Ljava/lang/String;

    return-object p0
.end method

.method public ssl(Z)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .locals 0

    .line 190
    iput-boolean p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->ssl:Z

    return-object p0
.end method

.method public ssl()Z
    .locals 1

    .line 187
    iget-boolean v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->ssl:Z

    return v0
.end method

.method public subject()Ljava/lang/String;
    .locals 1

    .line 219
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->subject:Ljava/lang/String;

    return-object v0
.end method

.method public subject(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .locals 0

    .line 222
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->subject:Ljava/lang/String;

    return-object p0
.end method

.method public toList()Ljava/lang/String;
    .locals 1

    .line 211
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->toList:Ljava/lang/String;

    return-object v0
.end method

.method public toList(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .locals 0

    .line 214
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->toList:Ljava/lang/String;

    return-object p0
.end method

.method public user()Ljava/lang/String;
    .locals 1

    .line 171
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->user:Ljava/lang/String;

    return-object v0
.end method

.method public user(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .locals 0

    .line 174
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->user:Ljava/lang/String;

    return-object p0
.end method
