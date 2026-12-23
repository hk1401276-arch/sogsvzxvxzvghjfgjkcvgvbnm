// কন্ট্রোল বাটন বা কমান্ড হ্যান্ডলারে যেখানে "Only the requester, admins, or server managers can control the music!" আছে,
// সেখানে নিচের চেকটি বসিয়ে দিন:

const isOwner = interaction.guild.ownerId === interaction.user.id;
const isManager =
  interaction.member.permissions.has("Administrator") ||
  interaction.member.permissions.has("ManageGuild");
const isRequester = currentTrack?.requester?.id === interaction.user.id;

if (!isOwner && !isManager && !isRequester) {
  return interaction.reply({
    content: "Only the requester, admins, or server managers can control the music!",
    ephemeral: true,
  });
}
