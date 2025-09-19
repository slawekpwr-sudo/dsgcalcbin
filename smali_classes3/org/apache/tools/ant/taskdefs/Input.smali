.class public Lorg/apache/tools/ant/taskdefs/Input;
.super Lorg/apache/tools/ant/Task;
.source "Input.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Input$HandlerType;,
        Lorg/apache/tools/ant/taskdefs/Input$Handler;
    }
.end annotation


# static fields
.field static synthetic class$org$apache$tools$ant$input$InputHandler:Ljava/lang/Class;


# instance fields
.field private addproperty:Ljava/lang/String;

.field private defaultvalue:Ljava/lang/String;

.field private handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

.field private message:Ljava/lang/String;

.field private messageAttribute:Z

.field private validargs:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 203
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 139
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->validargs:Ljava/lang/String;

    const-string v1, ""

    .line 140
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    .line 141
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    .line 142
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->defaultvalue:Ljava/lang/String;

    .line 143
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 110
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .locals 2

    .line 194
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->messageAttribute:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 197
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    return-void
.end method

.method public createHandler()Lorg/apache/tools/ant/taskdefs/Input$Handler;
    .locals 2

    .line 248
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

    if-nez v0, :cond_0

    .line 252
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Input$Handler;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Input$Handler;-><init>(Lorg/apache/tools/ant/taskdefs/Input;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

    .line 253
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

    return-object v0

    .line 249
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Cannot define > 1 nested input handler"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public execute()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 211
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 213
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "skipping "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " as property "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " has already been set."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Input;->log(Ljava/lang/String;)V

    return-void

    .line 219
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->validargs:Ljava/lang/String;

    if-eqz v0, :cond_1

    const/16 v1, 0x2c

    .line 220
    invoke-static {v0, v1}, Lorg/apache/tools/ant/util/StringUtils;->split(Ljava/lang/String;I)Ljava/util/Vector;

    move-result-object v0

    .line 221
    new-instance v1, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;-><init>(Ljava/lang/String;Ljava/util/Vector;)V

    goto :goto_0

    .line 223
    :cond_1
    new-instance v1, Lorg/apache/tools/ant/input/InputRequest;

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/input/InputRequest;-><init>(Ljava/lang/String;)V

    .line 225
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->defaultvalue:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/input/InputRequest;->setDefaultValue(Ljava/lang/String;)V

    .line 227
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getInputHandler()Lorg/apache/tools/ant/input/InputHandler;

    move-result-object v0

    goto :goto_1

    :cond_2
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Input$Handler;->access$100(Lorg/apache/tools/ant/taskdefs/Input$Handler;)Lorg/apache/tools/ant/input/InputHandler;

    move-result-object v0

    .line 231
    :goto_1
    invoke-interface {v0, v1}, Lorg/apache/tools/ant/input/InputHandler;->handleInput(Lorg/apache/tools/ant/input/InputRequest;)V

    .line 233
    invoke-virtual {v1}, Lorg/apache/tools/ant/input/InputRequest;->getInput()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 234
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_4

    :cond_3
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->defaultvalue:Ljava/lang/String;

    if-eqz v1, :cond_4

    move-object v0, v1

    .line 238
    :cond_4
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    if-eqz v1, :cond_5

    if-eqz v0, :cond_5

    .line 239
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public setAddproperty(Ljava/lang/String;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    return-void
.end method

.method public setDefaultvalue(Ljava/lang/String;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->defaultvalue:Ljava/lang/String;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    const/4 p1, 0x1

    .line 175
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->messageAttribute:Z

    return-void
.end method

.method public setValidargs(Ljava/lang/String;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->validargs:Ljava/lang/String;

    return-void
.end method
